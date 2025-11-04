#!/usr/bin/env python3
import rospy
import serial
import time
import math # 올바른 응답 길이를 계산하기 위해 math 모듈 추가
from arm_conveyor_control.srv import TaskCommand, TaskCommandResponse
from std_msgs.msg import Bool

# 시리얼 통신 객체는 전역적으로 선언되나, __init__에서 초기화됨
ser = None 

# --------------------------
# CRC16 계산 (Modbus RTU)
# --------------------------
def crc16(data):
    """
    Modbus RTU 프로토콜에 사용되는 CRC16(Cyclic Redundancy Check) 값을 계산합니다.
    """
    crc = 0xFFFF
    for pos in data:
        # 현재 바이트와 CRC 값을 XOR 연산
        crc ^= pos
        for _ in range(8):
            # 최하위 비트가 1이면 다항식(0xA001)과 XOR 연산
            if crc & 0x0001:
                crc >>= 1
                crc ^= 0xA001
            # 최하위 비트가 0이면 오른쪽으로 1비트 시프트
            else:
                crc >>= 1
    # 최종 CRC 값 반환
    return crc

# --------------------------
# 코일 쓰기 (ON/OFF - Function 0x05)
# --------------------------
def write_coil(slave_id, coil_addr, turn_on=True):
    """
    단일 코일(디지털 출력)의 상태를 ON(FF00) 또는 OFF(0000)로 설정합니다.
    :param slave_id: PLC 슬레이브 ID (1-247)
    :param coil_addr: 코일 시작 주소 (0-65535)
    :param turn_on: True면 ON, False면 OFF
    :return: 전송 성공 여부 (bool)
    """
    function_code = 0x05 # 코일 쓰기 기능 코드
    value = 0xFF00 if turn_on else 0x0000 # ON/OFF 값

    # Modbus 요청 패킷 생성
    packet = bytearray([
        slave_id, function_code,
        (coil_addr >> 8) & 0xFF, coil_addr & 0xFF, # 주소 (High, Low)
        (value >> 8) & 0xFF, value & 0xFF         # 값 (High, Low)
    ])
    
    # CRC 계산 및 패킷에 추가 (Low byte 먼저, High byte 나중에)
    crc = crc16(packet)
    packet += bytes([crc & 0xFF, (crc >> 8) & 0xFF])

    try:
        if ser:
            ser.write(packet)
            rospy.logdebug(f"[PLC] TX → {[hex(x) for x in packet]}")
            # 쓰기 명령 후에는 짧은 지연시간을 줍니다.
            time.sleep(0.05) 
            return True
        else:
            rospy.logerr("[PLC] 시리얼 포트가 초기화되지 않았습니다.")
            return False
    except Exception as e:
        rospy.logerr(f"[PLC] 전송 실패: {e}")
        return False

# --------------------------
# 코일 읽기 (Function 0x01)
# --------------------------
def read_coil(slave_id, coil_addr, count=1):
    """
    지정된 주소에서 코일 상태를 읽어옵니다. (코일 1개 읽기를 기본으로 함)
    :param slave_id: PLC 슬레이브 ID
    :param coil_addr: 코일 시작 주소
    :param count: 읽을 코일 개수
    :return: 코일 상태 (True/False) 또는 에러 시 None
    """
    function_code = 0x01
    
    # Modbus 요청 패킷 생성
    packet = bytearray([
        slave_id, function_code,
        (coil_addr >> 8) & 0xFF, coil_addr & 0xFF, # 시작 주소 (High, Low)
        (count >> 8) & 0xFF, count & 0xFF         # 읽을 개수 (High, Low)
    ])
    
    # CRC 계산 및 패킷에 추가
    crc = crc16(packet)
    packet += bytes([crc & 0xFF, (crc >> 8) & 0xFF])

    # 응답 길이를 동적으로 계산: ID(1) + FC(1) + 바이트 수(1) + 데이터 바이트 + CRC(2)
    # 데이터 바이트 수 = ceil(count / 8)
    expected_data_bytes = math.ceil(count / 8)
    min_expected_len = 3 + expected_data_bytes + 2 # 최소 6바이트 (1코일 읽기 기준)

    try:
        if not ser:
            rospy.logerr("[PLC] 시리얼 포트가 초기화되지 않았습니다.")
            return None

        ser.reset_input_buffer() # 입력 버퍼를 비워 이전 데이터를 제거
        ser.write(packet) # 요청 패킷 전송
        
        # PLC 응답 대기 시간. 응답이 불완전할 경우를 대비해 조금 길게 설정
        time.sleep(0.1) 
        
        # 최소 예상 길이만큼 읽으려고 시도. 더 많이 읽을 수도 있음
        # ser.read(min_expected_len) 대신 안전하게 더 큰 버퍼(min_expected_len + 2)를 지정
        resp = ser.read(min_expected_len + 2) 

        # 응답 길이 체크 (기존의 오류를 수정: 최소 7바이트가 아닌 6바이트)
        if len(resp) < min_expected_len:
            # PLC에서 응답이 아예 오지 않았거나, 불안정하여 불완전한 응답이 왔을 때만 경고
            rospy.logwarn(f"[PLC] 응답 부족: {resp} (예상 최소 길이: {min_expected_len}바이트)")
            return None

        # 예외 프레임 감지 (Function Code + 0x80)
        if resp[1] & 0x80:
            rospy.logwarn(f"[PLC] 예외 응답 발생: {hex(resp[2])}")
            return None

        # CRC 검증
        # Modbus RTU는 CRC-LRC 순서이므로, 마지막 두 바이트를 LSB, MSB 순서로 합침
        recv_crc = resp[-2] | (resp[-1] << 8)
        # 패킷의 CRC 부분을 제외한 나머지 데이터로 CRC 재계산
        calc_crc = crc16(resp[:-2]) 
        
        if recv_crc != calc_crc:
            rospy.logwarn(f"[PLC] CRC 불일치. 수신 CRC={hex(recv_crc)}, 계산 CRC={hex(calc_crc)}")
            return None

        # 데이터 파싱
        byte_count = resp[2]
        if byte_count != expected_data_bytes:
            rospy.logwarn(f"[PLC] 응답 바이트 수({byte_count}) 이상. 예상: {expected_data_bytes}")
            return None

        # Coil 상태 파싱 (첫 번째 코일 상태만 사용)
        # 데이터 시작 위치는 인덱스 3 (resp[3])
        # 코일의 상태는 해당 바이트의 최하위 비트(LSB)에 저장됨
        state = (resp[3] & 0x01) == 1
        
        rospy.logdebug(f"[PLC] RX ← {[hex(x) for x in resp]}")
        return state

    except Exception as e:
        rospy.logerr(f"[PLC] 읽기 실패: {e}")
        return None

# --------------------------
# 서비스 콜백 함수
# --------------------------
def handle_task(req):
    """
    ROS 서비스 요청 (/task_control)을 처리하는 콜백 함수입니다.
    PLC 코일에 명령을 전송합니다.
    """
    if req.target != "plc":
        return TaskCommandResponse(False, "target이 'plc'가 아닙니다.")

    rospy.loginfo(f"[PLC] 요청 수신 → command={req.command}, value={req.value}")
    cmd = req.command.lower()

    # M5 코일 (기본값)
    if cmd == "start":
        success = write_coil(slave_id, coil_addr, True)
        msg = f"PLC M{coil_addr} ON"
    elif cmd == "stop":
        success = write_coil(slave_id, coil_addr, False)
        msg = f"PLC M{coil_addr} OFF"
    # M7 코일 (기본값 + 1)
    elif cmd == "ok":
        success = write_coil(slave_id, coil_addr + 1, True)
        msg = f"PLC M{coil_addr + 1} OK 신호 전송"
    else:
        return TaskCommandResponse(False, f"알 수 없는 명령: {req.command}")

    if success:
        rospy.loginfo(f"[PLC] 명령 성공: {msg}")
        return TaskCommandResponse(True, msg)
    else:
        # write_coil 함수에서 이미 에러 로깅이 되었으므로, 실패만 보고
        return TaskCommandResponse(False, "PLC 전송 실패. 시리얼 연결 또는 PLC ID/주소를 확인하세요.")

# --------------------------
# 메인 루프 (PLC 상태 주기적 읽기)
# --------------------------
if __name__ == "__main__":
    rospy.init_node("plc_modbus_task_server")

    # ROS 파라미터 서버에서 설정값을 가져옵니다.
    port = rospy.get_param("~port", "/dev/ttyUSB0")
    baudrate = rospy.get_param("~baudrate", 9600)
    slave_id = rospy.get_param("~slave_id", 1) # PLC ID (일반적으로 1)
    coil_addr = rospy.get_param("~coil_addr", 7) # 쓰기 시작 코일 주소 (M6 임의)
    read_addr = rospy.get_param("~read_addr", 5)  # 읽기 코일 주소 (M5 기본)

    try:
        # 시리얼 통신 객체 초기화
        ser = serial.Serial(
            port=port, baudrate=baudrate,
            bytesize=8, parity='N', stopbits=1, timeout=1 # Modbus RTU 기본 설정
        )
        rospy.loginfo(f"[PLC] 포트 연결 성공: {port} @ {baudrate}bps")
    except Exception as e:
        # 시리얼 포트 연결 실패 시 에러 로깅 후 프로그램 종료
        rospy.logerr(f"[PLC] 시리얼 연결 실패: {e}")
        exit(1)

    # ROS 서비스 서버 초기화
    service = rospy.Service("/task_control_plc", TaskCommand, handle_task)
    rospy.loginfo("PLC Modbus 서비스 서버 시작 (/task_control_plc)")


    # PLC 상태 발행자 초기화
    plc_pub = rospy.Publisher("/plc/status", Bool, queue_size=10)
    rate = rospy.Rate(10)  # 2Hz (0.5초마다 PLC 상태를 읽음)

    # 메인 루프
    while not rospy.is_shutdown():
        # M60 코일 상태 읽기 (read_addr)
        state = read_coil(slave_id, read_addr, 1) 
        
        if state is not None:
            # 상태를 ROS 메시지로 발행
            msg = Bool(data=state)
            plc_pub.publish(msg)
            # 2초마다 상태를 로깅 (throttle 기능을 사용하여 로그 메시지 과부하 방지)
            rospy.loginfo_throttle(2, f"[PLC] M{read_addr} 상태: {'ON' if state else 'OFF'}")
            
        rate.sleep() # 루프 주기 유지
