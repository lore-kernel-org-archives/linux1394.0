Message-ID: <40A94B81.4080500@key.net>
From: Travis Griggs <tgriggs@key.net>
MIME-Version: 1.0
Subject: 2.6.5 broken?
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon May 17 16:34:02 2004
Content-Type: text/plain;
	charset="us-ascii";
	format="flowed"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394 <linux1394-devel@lists.sourceforge.net>

I've built a 2.6.5 kernel, built off the same .config as I was building 
2.6.2 variants. I'm using the same libraw installation, but one of our 
programs is no longer working. I'm getting lots of:


ay 17 10:28:56 sorter last message repeated 31 times
May 17 10:28:56 sorter kernel: ohci1394: fw-host0: rawiso xmit: packet 0 
crosses a page boundary
May 17 10:28:56 sorter kernel: ohci1394: fw-host0: IntEvent: 00000080

in syslog. Logging code at the point of the loop_iterate call is spewing 
forth with:

May 17 10:31:17 sorter sorter[384]: raw1394_loop_iterate(): Invalid argument

That's the perror output basically. If I revert to our 2.6.2 package, 
everything works fine. Are there known problems with the 2.6.5 driver 
code? 2.6.6 isn't really an option for us, it's got some broken second 
hd stuff in it.

-- 
Travis Griggs
Objologist
Key Technology
Achille's Heel?!?! What about "Goliath's Forehead"

-----------------------------------------
This email message is intended only for the addressee(s) and contains
information that may be confidential to and/or copyrighted by Key
Technology.  If you are not the intended recipient, please notify the
sender by reply email and immediately delete this email.  Use, disclosure
or reproduction of this email by anyone other than the intended
recipient(s) is strictly prohibited.  Any views expressed in the email are
those of the individual sender unless the sender expressly states them to
be the views of Key Technology.  No representation is made that this email
or any attachments are free of viruses.  Virus scanning is recommended and
is the responsibility of the recipient.




