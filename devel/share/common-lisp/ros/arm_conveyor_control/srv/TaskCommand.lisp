; Auto-generated. Do not edit!


(cl:in-package arm_conveyor_control-srv)


;//! \htmlinclude TaskCommand-request.msg.html

(cl:defclass <TaskCommand-request> (roslisp-msg-protocol:ros-message)
  ((target
    :reader target
    :initarg :target
    :type cl:string
    :initform "")
   (command
    :reader command
    :initarg :command
    :type cl:string
    :initform "")
   (value
    :reader value
    :initarg :value
    :type cl:float
    :initform 0.0))
)

(cl:defclass TaskCommand-request (<TaskCommand-request>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <TaskCommand-request>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'TaskCommand-request)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name arm_conveyor_control-srv:<TaskCommand-request> is deprecated: use arm_conveyor_control-srv:TaskCommand-request instead.")))

(cl:ensure-generic-function 'target-val :lambda-list '(m))
(cl:defmethod target-val ((m <TaskCommand-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader arm_conveyor_control-srv:target-val is deprecated.  Use arm_conveyor_control-srv:target instead.")
  (target m))

(cl:ensure-generic-function 'command-val :lambda-list '(m))
(cl:defmethod command-val ((m <TaskCommand-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader arm_conveyor_control-srv:command-val is deprecated.  Use arm_conveyor_control-srv:command instead.")
  (command m))

(cl:ensure-generic-function 'value-val :lambda-list '(m))
(cl:defmethod value-val ((m <TaskCommand-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader arm_conveyor_control-srv:value-val is deprecated.  Use arm_conveyor_control-srv:value instead.")
  (value m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <TaskCommand-request>) ostream)
  "Serializes a message object of type '<TaskCommand-request>"
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'target))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'target))
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'command))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'command))
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'value))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <TaskCommand-request>) istream)
  "Deserializes a message object of type '<TaskCommand-request>"
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'target) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'target) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'command) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'command) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'value) (roslisp-utils:decode-single-float-bits bits)))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<TaskCommand-request>)))
  "Returns string type for a service object of type '<TaskCommand-request>"
  "arm_conveyor_control/TaskCommandRequest")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'TaskCommand-request)))
  "Returns string type for a service object of type 'TaskCommand-request"
  "arm_conveyor_control/TaskCommandRequest")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<TaskCommand-request>)))
  "Returns md5sum for a message object of type '<TaskCommand-request>"
  "3f45adaf50e28b5cb7f440e642b35246")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'TaskCommand-request)))
  "Returns md5sum for a message object of type 'TaskCommand-request"
  "3f45adaf50e28b5cb7f440e642b35246")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<TaskCommand-request>)))
  "Returns full string definition for message of type '<TaskCommand-request>"
  (cl:format cl:nil "string target   # \"conveyor\" 또는 \"arm\"~%string command  # 예: \"start\",\"stop\",\"pick\",\"place\",\"home\",\"reverse\"~%float32 value~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'TaskCommand-request)))
  "Returns full string definition for message of type 'TaskCommand-request"
  (cl:format cl:nil "string target   # \"conveyor\" 또는 \"arm\"~%string command  # 예: \"start\",\"stop\",\"pick\",\"place\",\"home\",\"reverse\"~%float32 value~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <TaskCommand-request>))
  (cl:+ 0
     4 (cl:length (cl:slot-value msg 'target))
     4 (cl:length (cl:slot-value msg 'command))
     4
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <TaskCommand-request>))
  "Converts a ROS message object to a list"
  (cl:list 'TaskCommand-request
    (cl:cons ':target (target msg))
    (cl:cons ':command (command msg))
    (cl:cons ':value (value msg))
))
;//! \htmlinclude TaskCommand-response.msg.html

(cl:defclass <TaskCommand-response> (roslisp-msg-protocol:ros-message)
  ((success
    :reader success
    :initarg :success
    :type cl:boolean
    :initform cl:nil)
   (message
    :reader message
    :initarg :message
    :type cl:string
    :initform ""))
)

(cl:defclass TaskCommand-response (<TaskCommand-response>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <TaskCommand-response>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'TaskCommand-response)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name arm_conveyor_control-srv:<TaskCommand-response> is deprecated: use arm_conveyor_control-srv:TaskCommand-response instead.")))

(cl:ensure-generic-function 'success-val :lambda-list '(m))
(cl:defmethod success-val ((m <TaskCommand-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader arm_conveyor_control-srv:success-val is deprecated.  Use arm_conveyor_control-srv:success instead.")
  (success m))

(cl:ensure-generic-function 'message-val :lambda-list '(m))
(cl:defmethod message-val ((m <TaskCommand-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader arm_conveyor_control-srv:message-val is deprecated.  Use arm_conveyor_control-srv:message instead.")
  (message m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <TaskCommand-response>) ostream)
  "Serializes a message object of type '<TaskCommand-response>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'success) 1 0)) ostream)
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'message))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'message))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <TaskCommand-response>) istream)
  "Deserializes a message object of type '<TaskCommand-response>"
    (cl:setf (cl:slot-value msg 'success) (cl:not (cl:zerop (cl:read-byte istream))))
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'message) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'message) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<TaskCommand-response>)))
  "Returns string type for a service object of type '<TaskCommand-response>"
  "arm_conveyor_control/TaskCommandResponse")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'TaskCommand-response)))
  "Returns string type for a service object of type 'TaskCommand-response"
  "arm_conveyor_control/TaskCommandResponse")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<TaskCommand-response>)))
  "Returns md5sum for a message object of type '<TaskCommand-response>"
  "3f45adaf50e28b5cb7f440e642b35246")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'TaskCommand-response)))
  "Returns md5sum for a message object of type 'TaskCommand-response"
  "3f45adaf50e28b5cb7f440e642b35246")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<TaskCommand-response>)))
  "Returns full string definition for message of type '<TaskCommand-response>"
  (cl:format cl:nil "bool success~%string message~%~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'TaskCommand-response)))
  "Returns full string definition for message of type 'TaskCommand-response"
  (cl:format cl:nil "bool success~%string message~%~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <TaskCommand-response>))
  (cl:+ 0
     1
     4 (cl:length (cl:slot-value msg 'message))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <TaskCommand-response>))
  "Converts a ROS message object to a list"
  (cl:list 'TaskCommand-response
    (cl:cons ':success (success msg))
    (cl:cons ':message (message msg))
))
(cl:defmethod roslisp-msg-protocol:service-request-type ((msg (cl:eql 'TaskCommand)))
  'TaskCommand-request)
(cl:defmethod roslisp-msg-protocol:service-response-type ((msg (cl:eql 'TaskCommand)))
  'TaskCommand-response)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'TaskCommand)))
  "Returns string type for a service object of type '<TaskCommand>"
  "arm_conveyor_control/TaskCommand")