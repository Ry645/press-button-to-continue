class_name Util

static func setEnabled(node:Node, enabled:bool):
	node.visible = enabled
	node.process_mode = Node.PROCESS_MODE_INHERIT if enabled else Node.PROCESS_MODE_DISABLED
