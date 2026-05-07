 objdump -d --section=.text hello-vanilla > hello-vanilla.text.s
 objdump -d --section=.text hello-1234 > hello-1234.text.s
 diff hello-vanilla.text.s hello-1234.text.s -y | less
