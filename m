Message-ID: <20050406054005.21687.qmail@web15309.mail.cnb.yahoo.com>
From: =?gb2312?q?=CA=AF=20=CD=F5?= <willisfield@yahoo.com.cn>
Subject: RE: OHCI state machine question
In-Reply-To: 6667
MIME-Version: 1.0
Content-Type: multipart/alternative; boundary="0-648569218-1112766005=:21571"
Content-Transfer-Encoding: 8bit
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Apr  5 22:40:41 2005
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Keith.Bengston@csiro.au
Cc: linux1394-devel@lists.sourceforge.net

--0-648569218-1112766005=:21571
Content-Type: text/plain; charset=gb2312
Content-Transfer-Encoding: 8bit

Hi,Keith
    Thank you!
    I still have two question: 
    1, you had said :It is a "flow chart for processing a DMA context" and is executed each time an ISO packet is received. Do you mean the flow chart is for an ISO DMA context? I think this flow chart is for Asynchronous and Isochronous context.
   2, In the state,dead=0,run=1,active=1,Z>0, I know the descriptors are being processed. But when this successive descriptors is processed and come into the last descriptor whose Z value is 0. The active should be set to 0 by hardware. I don't see this in the flow chart, am I right?

The diagram is not a proper state transition diagram. It is a "flow chart for processing a DMA context" and is executed each time an ISO packet is received, beginning from the "start" bubble. 

"Done" only means that processing of the current packet is complete. 

-Keith

-----Original Message-----
From: linux1394-devel-admin@lists.sourceforge.net [mailto:linux1394-devel-admin@lists.sourceforge.net] On Behalf Of willisfield@yahoo.com.cn
Sent: Wednesday, 6 April 2005 2:35 AM
To: linux1394-devel@lists.sourceforge.net
Subject: OHCI state machine question


Hi,
I'm reading the 1394 Open Host Controller Interface Specification, I cann't understand the state machine of ContextControl registers. In the branch of dead=0,run=1,active=1,Z>0,it fall into a done state. I think in this state, the new descriptor will be processed, But I found the active will always be 1. In this state, the wake bit is "don't care", how to make this state machine to a new state?
Thanks for your reading and any answer is appreatiated!




Do You Yahoo!?
注册世界一流品质的雅虎免费电邮



---------------------------------
Do You Yahoo!?
注册世界一流品质的雅虎免费电邮
--0-648569218-1112766005=:21571
Content-Transfer-Encoding: 8bit
MIME-Version: 1.0
Content-Type: text/plain; charset="gb2312"

<DIV>Hi,Keith</DIV>
<DIV>&nbsp;&nbsp;&nbsp; Thank you!</DIV>
<DIV>&nbsp;&nbsp;&nbsp; I still have two question: </DIV>
<DIV>&nbsp;&nbsp;&nbsp; 1, you had said :It is a "flow chart for processing a DMA context" and is executed each time an ISO packet is received.&nbsp;Do you mean the flow chart is for an ISO DMA context? I think this flow chart is for Asynchronous and Isochronous context.</DIV>
<DIV>&nbsp;&nbsp; 2, In the state,dead=0,run=1,active=1,Z&gt;0, I know the descriptors are being processed. But when this successive descriptors is processed and come into the last descriptor whose Z value is 0. The active should be set to 0 by hardware. I don't see this in the flow chart,&nbsp;am I right?<BR></DIV>
<BLOCKQUOTE class=replbq style="PADDING-LEFT: 5px; MARGIN-LEFT: 5px; BORDER-LEFT: #1010ff 2px solid">The diagram is not a proper state transition diagram. It is a "flow chart for processing a DMA context" and is executed each time an ISO packet is received, beginning from the "start" bubble. <BR><BR>"Done" only means that processing of the current packet is complete. <BR><BR>-Keith<BR><BR>-----Original Message-----<BR>From: linux1394-devel-admin@lists.sourceforge.net [mailto:linux1394-devel-admin@lists.sourceforge.net] On Behalf Of willisfield@yahoo.com.cn<BR>Sent: Wednesday, 6 April 2005 2:35 AM<BR>To: linux1394-devel@lists.sourceforge.net<BR>Subject: OHCI state machine question<BR><BR><BR>Hi,<BR>I'm reading the 1394 Open Host Controller Interface Specification, I cann't understand the state machine of ContextControl registers. In the branch of dead=0,run=1,active=1,Z&gt;0,it fall into a done state. I think in this state, the new descriptor will be processed, But I found the active
 will always be 1. In this state, the wake bit is "don't care", how to make this state machine to a new state?<BR>Thanks for your reading and any answer is appreatiated!<BR><BR><BR><BR><BR>Do You Yahoo!?<BR>注册世界一流品质的雅虎免费电邮<BR></BLOCKQUOTE><p><br><hr size=1>
<b>Do You Yahoo!?</b><br>
<a href="http://cn.rd.yahoo.com/mail_cn/tag/1g/*http://cn.mail.yahoo.com/" target=blank>注册世界一流品质的雅虎免费电邮</a>
--0-648569218-1112766005=:21571--



