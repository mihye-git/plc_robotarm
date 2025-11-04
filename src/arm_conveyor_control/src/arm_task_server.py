#!/usr/bin/env python3
import rospy
from arm_conveyor_control.srv import TaskCommand, TaskCommandResponse
from std_msgs.msg import String
from pymycobot.mycobot import MyCobot
import time

def handle_task(req):
    """서비스 요청 처리: 'arm' 명령 수신 시 그리퍼 동작"""
    if req.target != "arm":
        return TaskCommandResponse(False, "target이 'arm'이 아닙니다.")
    rospy.loginfo(f"[ARM] 명령 수신 → {req.command}")

    status_pub = rospy.Publisher("/arm/status", String, queue_size=10)

    if req.command.lower() == "start":
        rospy.loginfo("[ARM] 작업 시작")
        status_pub.publish("작업중")

        try:
            # === 그리퍼 제어 ===
            rospy.loginfo("[ARM] 그리퍼 열기 (Open)")
            # mc.set_gripper_state(1, 70, 1)   # 1=open, 속도=70, 블록=1
            mc.send_angle(6, 50, 20)
            time.sleep(2)
            
            rospy.loginfo("[ARM] 그리퍼 닫기 (Close)")
            mc.send_angle(6, 0, 20)
            # mc.set_gripper_state(0, 70, 1)   # 0=close, 속도=70, 블록=1
            time.sleep(2)

        except Exception as e:
            rospy.logerr(f"[ARM] 제어 실패: {e}")
            status_pub.publish("에러")
            return TaskCommandResponse(False, f"로봇 제어 실패: {e}")

        rospy.loginfo("[ARM] 작업 완료")
        status_pub.publish("완료")
        return TaskCommandResponse(True, "그리퍼 동작 완료")

    else:
        return TaskCommandResponse(False, f"알 수 없는 명령: {req.command}")


if __name__ == "__main__":
    rospy.init_node("arm_task_server")

    # MyCobot USB 연결 설정
    serial_port = "/dev/ttyACM0"
    baudrate = 115200  # 기본 통신 속도

    try:
        mc = MyCobot(serial_port, baudrate)
        rospy.loginfo(f"[ARM] USB 시리얼 연결 성공 ({serial_port}:{baudrate})")
    except Exception as e:
        rospy.logerr(f"[ARM] MyCobot USB 시리얼 연결 실패: {e}")
        exit(1)

    # 서비스 등록
    srv = rospy.Service("/task_control_arm", TaskCommand, handle_task)
    rospy.loginfo("✅ ARM Task Server 시작 (/task_control_arm)")
    rospy.spin()
