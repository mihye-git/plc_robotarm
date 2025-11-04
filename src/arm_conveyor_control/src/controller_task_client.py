#!/usr/bin/env python3
import rospy
from arm_conveyor_control.srv import TaskCommand
from std_msgs.msg import Bool, String

# 전역 플래그
last_plc_state = False  # 이전 상태 저장 (상태 변화 감지용)
is_task_running = False  # 중복 호출 방지용

def arm_status_callback(msg):
    """로봇암 상태 수신 콜백"""
    global is_task_running
    rospy.loginfo(f"[CONTROLLER] 로봇암 상태 수신 → {msg.data}")

    if msg.data == "완료":
        rospy.loginfo("[CONTROLLER] 로봇암 작업 완료 → 대기 상태로 전환")
        is_task_running = False  # 다음 신호 대기

def plc_status_callback(msg):
    """PLC 상태 수신 콜백"""
    global last_plc_state, is_task_running

    if msg.data != last_plc_state:
        rospy.loginfo(f"[CONTROLLER] PLC 상태 변경 감지 → {msg.data}")
        last_plc_state = msg.data

        # PLC 신호가 ON(True)이 되었을 때만 로봇암 시작 명령
        if msg.data and not is_task_running:
            is_task_running = True
            rospy.loginfo("[CONTROLLER] PLC 신호 ON 감지 → 로봇암에 작업 시작 명령 전송")
            send_arm_command("start")

def send_arm_command(command):
    """로봇암에 서비스 요청 전송"""
    try:
        rospy.wait_for_service("/task_control_arm")
        proxy = rospy.ServiceProxy("/task_control_arm", TaskCommand)
        resp = proxy("arm", command, 0.0)
        rospy.loginfo(f"[CONTROLLER] ARM 응답 → success={resp.success}, message='{resp.message}'")
    except Exception as e:
        rospy.logerr(f"[CONTROLLER] 로봇암 서비스 호출 실패: {e}")


def main():
    rospy.init_node("controller_task_client")

    # 토픽 구독
    rospy.Subscriber("/plc/status", Bool, plc_status_callback)
    rospy.Subscriber("/arm/status", String, arm_status_callback)

    rospy.loginfo("[CONTROLLER] PLC 상태 감시 및 로봇암 제어 노드 시작")
    rospy.spin()

if __name__ == "__main__":
    main()
