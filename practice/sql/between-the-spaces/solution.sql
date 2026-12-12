select msg_id, sum(char_length(trim(content))- char_length(replace(trim(content)," ","")) + 1) as word_count
from chat_msgs
group by msg_id
