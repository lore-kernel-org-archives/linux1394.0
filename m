Subject: question about hpsb_speedto_maxrec[]
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
Message-Id: <1054152369.1230.38.camel@stevek>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed May 28 13:07:04 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394dev <linux1394-devel@lists.sourceforge.net>

I was looking at the values in the array hpsb_speedto_maxrec[] and
noticed that it starts with a value of 7 which corresponds to a payload
size of 256 bytes.  Is there a reason that it starts with 7 rather than
8 or is this a bug that has been overlooked?

-- 
Steve Kinneberg
ACM Systems
3034 Gold Canal Drive
Rancho Cordova, CA  95670
Phone: (916) 463-7987
Email: kinnebergsteve at acmsystems dot com




