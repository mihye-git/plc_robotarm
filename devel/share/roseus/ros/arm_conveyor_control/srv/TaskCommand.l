;; Auto-generated. Do not edit!


(when (boundp 'arm_conveyor_control::TaskCommand)
  (if (not (find-package "ARM_CONVEYOR_CONTROL"))
    (make-package "ARM_CONVEYOR_CONTROL"))
  (shadow 'TaskCommand (find-package "ARM_CONVEYOR_CONTROL")))
(unless (find-package "ARM_CONVEYOR_CONTROL::TASKCOMMAND")
  (make-package "ARM_CONVEYOR_CONTROL::TASKCOMMAND"))
(unless (find-package "ARM_CONVEYOR_CONTROL::TASKCOMMANDREQUEST")
  (make-package "ARM_CONVEYOR_CONTROL::TASKCOMMANDREQUEST"))
(unless (find-package "ARM_CONVEYOR_CONTROL::TASKCOMMANDRESPONSE")
  (make-package "ARM_CONVEYOR_CONTROL::TASKCOMMANDRESPONSE"))

(in-package "ROS")





(defclass arm_conveyor_control::TaskCommandRequest
  :super ros::object
  :slots (_target _command _value ))

(defmethod arm_conveyor_control::TaskCommandRequest
  (:init
   (&key
    ((:target __target) "")
    ((:command __command) "")
    ((:value __value) 0.0)
    )
   (send-super :init)
   (setq _target (string __target))
   (setq _command (string __command))
   (setq _value (float __value))
   self)
  (:target
   (&optional __target)
   (if __target (setq _target __target)) _target)
  (:command
   (&optional __command)
   (if __command (setq _command __command)) _command)
  (:value
   (&optional __value)
   (if __value (setq _value __value)) _value)
  (:serialization-length
   ()
   (+
    ;; string _target
    4 (length _target)
    ;; string _command
    4 (length _command)
    ;; float32 _value
    4
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; string _target
       (write-long (length _target) s) (princ _target s)
     ;; string _command
       (write-long (length _command) s) (princ _command s)
     ;; float32 _value
       (sys::poke _value (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; string _target
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _target (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;; string _command
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _command (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;; float32 _value
     (setq _value (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;;
   self)
  )

(defclass arm_conveyor_control::TaskCommandResponse
  :super ros::object
  :slots (_success _message ))

(defmethod arm_conveyor_control::TaskCommandResponse
  (:init
   (&key
    ((:success __success) nil)
    ((:message __message) "")
    )
   (send-super :init)
   (setq _success __success)
   (setq _message (string __message))
   self)
  (:success
   (&optional (__success :null))
   (if (not (eq __success :null)) (setq _success __success)) _success)
  (:message
   (&optional __message)
   (if __message (setq _message __message)) _message)
  (:serialization-length
   ()
   (+
    ;; bool _success
    1
    ;; string _message
    4 (length _message)
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; bool _success
       (if _success (write-byte -1 s) (write-byte 0 s))
     ;; string _message
       (write-long (length _message) s) (princ _message s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; bool _success
     (setq _success (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;; string _message
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _message (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;;
   self)
  )

(defclass arm_conveyor_control::TaskCommand
  :super ros::object
  :slots ())

(setf (get arm_conveyor_control::TaskCommand :md5sum-) "3f45adaf50e28b5cb7f440e642b35246")
(setf (get arm_conveyor_control::TaskCommand :datatype-) "arm_conveyor_control/TaskCommand")
(setf (get arm_conveyor_control::TaskCommand :request) arm_conveyor_control::TaskCommandRequest)
(setf (get arm_conveyor_control::TaskCommand :response) arm_conveyor_control::TaskCommandResponse)

(defmethod arm_conveyor_control::TaskCommandRequest
  (:response () (instance arm_conveyor_control::TaskCommandResponse :init)))

(setf (get arm_conveyor_control::TaskCommandRequest :md5sum-) "3f45adaf50e28b5cb7f440e642b35246")
(setf (get arm_conveyor_control::TaskCommandRequest :datatype-) "arm_conveyor_control/TaskCommandRequest")
(setf (get arm_conveyor_control::TaskCommandRequest :definition-)
      "string target   # \"conveyor\" 또는 \"arm\"
string command  # 예: \"start\",\"stop\",\"pick\",\"place\",\"home\",\"reverse\"
float32 value
---
bool success
string message

")

(setf (get arm_conveyor_control::TaskCommandResponse :md5sum-) "3f45adaf50e28b5cb7f440e642b35246")
(setf (get arm_conveyor_control::TaskCommandResponse :datatype-) "arm_conveyor_control/TaskCommandResponse")
(setf (get arm_conveyor_control::TaskCommandResponse :definition-)
      "string target   # \"conveyor\" 또는 \"arm\"
string command  # 예: \"start\",\"stop\",\"pick\",\"place\",\"home\",\"reverse\"
float32 value
---
bool success
string message

")



(provide :arm_conveyor_control/TaskCommand "3f45adaf50e28b5cb7f440e642b35246")


