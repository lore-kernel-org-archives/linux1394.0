Message-ID: <20041211165432.41729.qmail@web15302.mail.bjs.yahoo.com>
From: =?gb2312?q?=CA=AF=20=CD=F5?= <willisfield@yahoo.com.cn>
Subject: ieee1394 in RTEMS!
MIME-Version: 1.0
Content-Type: multipart/alternative; boundary="0-332642273-1102784072=:38351"
Content-Transfer-Encoding: 8bit
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Dec 11 08:55:05 2004
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

--0-332642273-1102784072=:38351
Content-Type: text/plain; charset=gb2312
Content-Transfer-Encoding: 8bit

Hi,
Now, I'm trying a 1394 controller---VIA's VT6306 to work on our RTEMS system.I come with a problem , after Initialize all the registers and initialize the AT and AR dma ctx, I than send a descriptor address to AT req's CommandPtr ,and than set the ControlContext Set register to run.But it doesn't work,and I got a "evt_flushed" event code.
I'm puzzling of that,I don't know when the BUS RESET created and who make it!
wish you help,very thanks!
 



---------------------------------
Do You Yahoo!?
注册世界一流品质的雅虎免费电邮
--0-332642273-1102784072=:38351
Content-Transfer-Encoding: 8bit
MIME-Version: 1.0
Content-Type: text/plain; charset="gb2312"

<DIV>Hi,</DIV>
<DIV>Now, I'm trying a 1394 controller---VIA's VT6306 to work on our RTEMS system.I come with a problem , after Initialize all the registers and initialize the AT and AR dma ctx, I than send a descriptor address to AT req's CommandPtr ,and than set the ControlContext Set register to run.But it doesn't work,and I got a "evt_flushed" event code.</DIV>
<DIV>I'm puzzling of that,I don't know when the BUS RESET created and who make it!</DIV>
<DIV>wish you help,very thanks!</DIV>
<DIV>&nbsp;</DIV><p><br><hr size=1>
<b>Do You Yahoo!?</b><br>
<a href="http://cn.rd.yahoo.com/mail_cn/tag/1g/*http://cn.mail.yahoo.com/" target=blank>注册世界一流品质的雅虎免费电邮</a>
--0-332642273-1102784072=:38351--



