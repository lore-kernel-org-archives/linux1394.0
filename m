Message-ID: <20050405163523.2214.qmail@web15308.mail.bjs.yahoo.com>
From: =?gb2312?q?=CA=AF=20=CD=F5?= <willisfield@yahoo.com.cn>
Subject: OHCI state machine question
MIME-Version: 1.0
Content-Type: multipart/alternative; boundary="0-36655972-1112718923=:1710"
Content-Transfer-Encoding: 8bit
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Apr  5 09:36:10 2005
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

--0-36655972-1112718923=:1710
Content-Type: text/plain; charset=gb2312
Content-Transfer-Encoding: 8bit

Hi,
I'm reading the 1394 Open Host Controller Interface Specification, I cann't understand the state machine of ContextControl registers. In the branch of dead=0,run=1,active=1,Z>0,it fall into a done state. I think in this state, the new descriptor will be processed, But I found the active will always be 1. In this state, the wake bit is "don't care", how to make this state machine to a new state?
Thanks for your reading and any answer is appreatiated!



---------------------------------
Do You Yahoo!?
注册世界一流品质的雅虎免费电邮
--0-36655972-1112718923=:1710
Content-Transfer-Encoding: 8bit
MIME-Version: 1.0
Content-Type: text/plain; charset="gb2312"

<DIV>Hi,</DIV>
<DIV>I'm reading the 1394 Open Host Controller Interface Specification, I cann't understand the state machine of ContextControl registers. In the branch of dead=0,run=1,active=1,Z&gt;0,it fall into a done state. I think in this state, the new descriptor will be processed, But I found the active will always be 1. In this state, the wake bit is "don't care", how to make this state machine to a new state?</DIV>
<DIV>Thanks for your reading and any answer is appreatiated!</DIV><p><br><hr size=1>
<b>Do You Yahoo!?</b><br>
<a href="http://cn.rd.yahoo.com/mail_cn/tag/1g/*http://cn.mail.yahoo.com/" target=blank>注册世界一流品质的雅虎免费电邮</a>
--0-36655972-1112718923=:1710--



