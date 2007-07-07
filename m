Message-ID: <468F389D.2010406@ai.sri.com>
Date: Fri, 06 Jul 2007 23:54:21 -0700
From: Kurt Konolige <konolige@AI.SRI.COM>
MIME-Version: 1.0
Subject: new stack
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Sorry if this is posted twice...

Ok, I have someone using one of my devices on Fedora Core 7, which seems 
to use the new FW stack (fw_core, fw_ohci).  raw1394 access seems to 
work fine, but the video1394 ioctl's don't work against /dev/fw1.  Is 
video1394 gone from the new stack?  Is the replacement to run through 
libdc1394?

Cheers --Kurt



