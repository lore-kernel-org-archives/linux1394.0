Message-ID: <4980DE9D.6080109@s5r6.in-berlin.de>
Date: Wed, 28 Jan 2009 23:39:25 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: firewire bug
References: <BAY117-W43AADD9A87374ABBFCBDF8F2D80@phx.gbl>
	<496B7D19.7040102@s5r6.in-berlin.de>
	<BAY117-W545A17E503494C27A411BBF2D70@phx.gbl>
	<497391ED.20109@s5r6.in-berlin.de>
	<49761DE4.4090001@s5r6.in-berlin.de>
In-Reply-To: <49761DE4.4090001@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

>>>>> jaunty-desktop-i386.iso (kernel:2.6.28):
>>>>> starting machine with canon md110 connected in firewire port end in
>>>>> hang after few seconds. Caps lock flashes.

Another update via personal mail from the reporter:  The camcorder is
now not accessible anymore from another previously working PC, and also
not from Windows.  IOW its port is dead now.  I find it therefore highly
likely that the bus reset storms (which caused the firewire-core/-ohci
DoS and the ieee1394/ohci1394 crash as per initial report) were caused
by progressively failing hardware.
-- 
Stefan Richter
-=====-==--= ---= ===--
http://arcgraph.de/sr/



