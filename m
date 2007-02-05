Message-ID: <e6babb600702051521l4a08eb2dw2a7f423fd0d7edd7@mail.gmail.com>
Date: Mon, 5 Feb 2007 16:21:22 -0700
From: "Robert Crocombe" <rcrocomb@gmail.com>
Subject: ohci1394 broke 2.6.19 -> 2.6.20-rc1
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel <linux1394-devel@lists.sourceforge.net>, linux-kernel <linux-kernel@vger.kernel.org>

Prior to testing a patch for bugzilla bug 7569 (hosts lost on bus
reset), I wanted to reproduce the behavior.  I can under the noted
2.6.16-blah kernels, but moving to anything more recent than 2.6.19
means ohci1394 is non-functional (no 1394 hosts are detected) and the
module cannot be removed.

I have narrowed it down to 2.6.19 works, 2.6.20-rc1 doesn't.  Lots of detail at:

http://bugzilla.kernel.org/show_bug.cgi?id=7942

-- 
Robert Crocombe



