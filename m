Message-ID: <20030324120425.13434.qmail@web21511.mail.yahoo.com>
From: =?iso-8859-7?q?=CD=E9=EA=FC=EB=E1=EF=F2=20=CA=E1=EB=EF=E3=F1=DF=E4=E7=F2?= <nikos_kalogridis@yahoo.gr>
Subject: Re: creative zen firewire driver
In-Reply-To: <200303231824.h2NIO8dk005164@hirsch.in-berlin.de>
MIME-Version: 1.0
Content-Type: multipart/alternative; boundary="0-1046691712-1048507465=:13208"
Content-Transfer-Encoding: 8bit
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Mar 24 04:05:20 2003
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

--0-1046691712-1048507465=:13208
Content-Type: text/plain; charset=iso-8859-7
Content-Transfer-Encoding: 8bit


thanks for the tip but unfortunately no such entries exist in the zen device ;-( seem it is something custom from creative.
 Stefan Richter <stefanr@s5r6.in-berlin.de> wrote:On 23 Mar, Νικόλαος Καλογρίδης wrote:
> Is there any kind of handshake which all sbp2 conforming devices do?

They should have a unit directory in the config rom with software
specifier ID 0x00609e and software version 0x010483. If the Zen
reports other values, you could hack SBP2_UNIT_SPEC_ID_ENTRY and
SBP2_SW_VERSION_ENTRY in sbp2.h to force association of the sbp2
driver with this unit, but I don't think it is a SBP-2 device if
it lacks these entries.
-- 
Stefan Richter
-=====-=--== --== =-===
http://arcgraph.de/sr/



---------------------------------
Do You Yahoo!?
Αποκτήστε την δωρεάν σας@yahoo.gr διεύθυνση  στο Yahoo! Mail.

--0-1046691712-1048507465=:13208
Content-Transfer-Encoding: 8bit
MIME-Version: 1.0
Content-Type: text/plain; charset="iso-8859-7"

<P>thanks for the tip but unfortunately no such entries exist in the zen device ;-( seem it is something custom from creative.
<P>&nbsp;<B><I>Stefan Richter &lt;stefanr@s5r6.in-berlin.de&gt;</I></B> wrote:
<BLOCKQUOTE style="PADDING-LEFT: 5px; MARGIN-LEFT: 5px; BORDER-LEFT: #1010ff 2px solid">On 23 Mar, Νικόλαος Καλογρίδης wrote:<BR>&gt; Is there any kind of handshake which all sbp2 conforming devices do?<BR><BR>They should have a unit directory in the config rom with software<BR>specifier ID 0x00609e and software version 0x010483. If the Zen<BR>reports other values, you could hack SBP2_UNIT_SPEC_ID_ENTRY and<BR>SBP2_SW_VERSION_ENTRY in sbp2.h to force association of the sbp2<BR>driver with this unit, but I don't think it is a SBP-2 device if<BR>it lacks these entries.<BR>-- <BR>Stefan Richter<BR>-=====-=--== --== =-===<BR>http://arcgraph.de/sr/<BR></BLOCKQUOTE><p><br><hr size=1><b>Do You Yahoo!?</b><br>Αποκτήστε την δωρεάν σας
@yahoo.gr διεύθυνση  στο 
<a href="http://www.otenet.gr/">Yahoo! Mail</a>.<br>
--0-1046691712-1048507465=:13208--



