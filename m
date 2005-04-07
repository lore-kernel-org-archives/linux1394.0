Message-ID: <20050407172030.54831.qmail@web15306.mail.bjs.yahoo.com>
From: =?gb2312?q?=CA=AF=20=CD=F5?= <willisfield@yahoo.com.cn>
Subject: RE: OHCI state machine question
In-Reply-To: 6667
MIME-Version: 1.0
Content-Type: multipart/alternative; boundary="0-1304543988-1112894430=:53824"
Content-Transfer-Encoding: 8bit
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Apr  7 10:21:12 2005
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Keith.Bengston@csiro.au
Cc: linux1394-devel@lists.sourceforge.net

--0-1304543988-1112894430=:53824
Content-Type: text/plain; charset=gb2312
Content-Transfer-Encoding: 8bit


Yesday, I did the test again and found the active bit's value remain unchaged!

The test is like this: In the dma_trm_flush function,if( run==1) and active ==1,I will let the processor wait for active bit change to active ==0 situation in a while loop.

Every time I can see the value of ContextControl register is 0x8400, the active bit remain unchaged, while Z==0 !

--willisfield

 



---------------------------------
Do You Yahoo!?
注册世界一流品质的雅虎免费电邮
--0-1304543988-1112894430=:53824
Content-Transfer-Encoding: 8bit
MIME-Version: 1.0
Content-Type: text/plain; charset="gb2312"

<P>Yesday, I did the test again and found the active bit's value remain unchaged!</P>
<P>The test is like this: In the dma_trm_flush function,if( run==1) and active ==1,I will let the processor wait for active bit change to active ==0 situation in a while loop.</P>
<P>Every time I can see the value of ContextControl register is 0x8400, the active bit remain unchaged, while Z==0 !</P>
<P>--willisfield</P>
<P>&nbsp;</P><p><br><hr size=1>
<b>Do You Yahoo!?</b><br>
<a href="http://cn.rd.yahoo.com/mail_cn/tag/1g/*http://cn.mail.yahoo.com/" target=blank>注册世界一流品质的雅虎免费电邮</a>
--0-1304543988-1112894430=:53824--



