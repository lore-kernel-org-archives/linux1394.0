Message-ID: <20050406164623.38194.qmail@web15306.mail.bjs.yahoo.com>
From: =?gb2312?q?=CA=AF=20=CD=F5?= <willisfield@yahoo.com.cn>
Subject: sbp2 read question
MIME-Version: 1.0
Content-Type: multipart/alternative; boundary="0-618417804-1112805983=:36767"
Content-Transfer-Encoding: 8bit
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Apr  6 09:47:20 2005
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

--0-618417804-1112805983=:36767
Content-Type: text/plain; charset=gb2312
Content-Transfer-Encoding: 8bit

Hi,
   I'm using a simplified OHCI driver to read a 1394 HDD's data using Sbp2 protocol. HDD means hard disk.
  I think the process of read first 512 bytes of HDD is like this:
   Logon the HDD: 
             -> send a block write request --> receive a block read request to get the ORB -> receive a block write request to write the logon ID --> receive a block write request to write the status field to tell the initiator  this transaction is complete.
 
 Read the HDD: 
          -> send a block write request --> receive a block read request to get the ORB -> receive a block write request to write the data I had requested  --> receive a block write request to write the status field to tell the initiator  this transaction is complete.
 
 is the process right?
 I  got a logon ID successfully, and the logon transaction is complete.But after I send a block write request to the receive command register of HDD(0xfffff0010008, fix me), I receive a block read request which is not complete, I had saw the data in the PCI bus, the packet is also not complete(May be the first quadlet is missed or the second or third quadlet is missed). 
   Thanks for your reading and any answer is appreatiated!




---------------------------------
Do You Yahoo!?
注册世界一流品质的雅虎免费电邮
--0-618417804-1112805983=:36767
Content-Transfer-Encoding: 8bit
MIME-Version: 1.0
Content-Type: text/plain; charset="gb2312"

<DIV>Hi,</DIV>
<DIV>&nbsp;&nbsp; I'm using a simplified OHCI driver to&nbsp;read a 1394 HDD's data using Sbp2 protocol. HDD means hard disk.</DIV>
<DIV>&nbsp; I think the process of read first 512 bytes of HDD is like this:</DIV>
<DIV>&nbsp;&nbsp; Logon the HDD: </DIV>
<DIV>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; -&gt; send a block write request --&gt; receive a block read request to get the ORB -&gt; receive a block write request to write the logon ID --&gt; receive a block write request to write the status field to tell the initiator&nbsp; this transaction is complete.</DIV>
<DIV>&nbsp;</DIV>
<DIV>&nbsp;Read the HDD: </DIV>
<DIV>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; -&gt; send a block write request --&gt; receive a block read request to get the ORB -&gt; receive a block write request to write the&nbsp;data I had requested &nbsp;--&gt; receive a block write request to write the status field to tell the initiator&nbsp; this transaction is complete.</DIV>
<DIV>&nbsp;</DIV>
<DIV>&nbsp;is the process right?</DIV>
<DIV>&nbsp;I&nbsp;&nbsp;got a logon ID successfully, and the logon transaction is complete.But after I send a block write request to the receive command register of HDD(0xfffff0010008, fix me), I receive a block read request which is not complete, I had saw the data in the PCI bus, the packet is also not complete(May be the first quadlet is missed or the second or third quadlet is missed). </DIV>
<DIV>&nbsp;&nbsp; Thanks for your reading and any answer is appreatiated!<BR></DIV><p><br><hr size=1>
<b>Do You Yahoo!?</b><br>
<a href="http://cn.rd.yahoo.com/mail_cn/tag/1g/*http://cn.mail.yahoo.com/" target=blank>注册世界一流品质的雅虎免费电邮</a>
--0-618417804-1112805983=:36767--



