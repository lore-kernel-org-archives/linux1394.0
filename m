Message-ID: <20050406161234.84434.qmail@web15308.mail.bjs.yahoo.com>
From: =?gb2312?q?=CA=AF=20=CD=F5?= <willisfield@yahoo.com.cn>
Subject: RE: OHCI state machine question
In-Reply-To: 6667
MIME-Version: 1.0
Content-Type: multipart/alternative; boundary="0-1667390410-1112803954=:83831"
Content-Transfer-Encoding: 8bit
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Apr  6 09:13:11 2005
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Keith.Bengston@csiro.au
Cc: linux1394-devel@lists.sourceforge.net

--0-1667390410-1112803954=:83831
Content-Type: text/plain; charset=gb2312
Content-Transfer-Encoding: 8bit

Hi, Keith
    You had help me much, thanks!
    Yes, we have the same copy.
    Two days ago, I had made a test to see the active's value. I make a situation when the HostController processing a context, a new packet was inserted into the context,AT context,eg.(in kernel 2.6, 1394 subsystem will set wake=0 which ignore active's value to avoid race condition). 
   I think the host controller will process the changed context automatically, But in the while loop, I found the active had not changed, always 1.
  I don't know why, maybe the compiler had optimized the reg_read sentence. I will do this experiment and make the compiler do not optimize the reg_read to see the active's value.
  By the way, I'm using VIA vt6306 PCI-IEEE1394 chip.
  
 



---------------------------------
Do You Yahoo!?
注册世界一流品质的雅虎免费电邮
--0-1667390410-1112803954=:83831
Content-Transfer-Encoding: 8bit
MIME-Version: 1.0
Content-Type: text/plain; charset="gb2312"

<DIV>Hi, Keith</DIV>
<DIV>&nbsp;&nbsp;&nbsp; You had help me much, thanks!</DIV>
<DIV>&nbsp;&nbsp;&nbsp;&nbsp;Yes, we have the same&nbsp;copy.<BR>&nbsp;&nbsp;&nbsp; Two days ago, I had made a test to see the active's value. I make a situation when the HostController processing a context,&nbsp;a new packet&nbsp;was inserted into the context,AT context,eg.(in kernel 2.6, 1394 subsystem&nbsp;will set wake=0 which ignore active's value to avoid race condition).&nbsp;</DIV>
<DIV>&nbsp;&nbsp; I think the host controller will process the changed context automatically, But in the while loop, I found the active had not changed, always 1.</DIV>
<DIV>&nbsp; I don't know why, maybe the compiler had optimized the reg_read sentence. I will do this experiment and make the compiler do not optimize the reg_read to see the active's value.</DIV>
<DIV>&nbsp; By the way, I'm using VIA vt6306 PCI-IEEE1394 chip.</DIV>
<DIV>&nbsp; </DIV>
<DIV>&nbsp;</DIV><p><br><hr size=1>
<b>Do You Yahoo!?</b><br>
<a href="http://cn.rd.yahoo.com/mail_cn/tag/1g/*http://cn.mail.yahoo.com/" target=blank>注册世界一流品质的雅虎免费电邮</a>
--0-1667390410-1112803954=:83831--



