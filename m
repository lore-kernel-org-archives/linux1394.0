Subject: Dynamic ConfigROM Support
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
Message-Id: <1054242693.19130.117.camel@stevek>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu May 29 14:12:09 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394dev <linux1394-devel@lists.sourceforge.net>

I'm starting to look into ConfigROM support for eth1394 and have a
couple questions.  I've taken a glance at the librom1394 in Dan
Dennedy's libavc1394 package and I've found the configuration rom
generator code the Kristian Hogsberg posted to the list in March of last
year.  I seem to recall the Ben had put some additional work into what
Kristian started, but I have been unable to find any code related to
that effort.

What I'd like to know is does anybody have any problems with porting the
librom1394 code to kernel space or would the generic IEEE 1212 support
that Kristian started be the preferred route for kernel side dynamic
ConfigROM support.

I think that porting librom1394 code to the kernel would be easier, but
I think that it may not be as flexible as what Kristian was aiming for.

I'm really curious to hear what others have to say about this.

Thanks,
-- 
Steve Kinneberg
ACM Systems
3034 Gold Canal Drive
Rancho Cordova, CA  95670
Phone: (916) 463-7987
Email: kinnebergsteve at acmsystems dot com




