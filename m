Message-ID: <3DC4C0C8.2070706@goingware.com>
From: "Michael D. Crawford" <crawford@goingware.com>
MIME-Version: 1.0
Subject: Compile error in amdtp.c on PowerPC Mac
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Nov  2 22:22:35 2002
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I'm building kernel 2.4.19 on a PowerPC Macintosh 8500.  I'm using the 
debian kernel 2.4.19-4 (I think) and the corresponding powerpc patch 
that debian supplies.

I get the following error message when I compile drivers/ieee1394/amdtp.c:

amdtp.c:126: #error Big endian bitfields not tested
amdtp.c: In function `fill_packet':
amdtp.c:765: dereferencing pointer to incomplete type

this last is repeated about a dozen times for lines up through line 780, 
then the build aborts.

Looking at line 126 in amdtp.c, it has:

#ifdef __BIG_ENDIAN_BITFIELD

then the #error, then after the else is the struct with the bitfields in it.

I have a big endian machine so perhaps it would be helpful if I could 
define the bitfields for you.

However, the file implements the "Audio and Music Data Transmission 
Protocol".  I don't have any devices that talk that protocol so I can't 
really test it.  I'm also kind of short of cash right now so I can't 
just go buy some hardware to test it.  Maybe if someone had a widget 
they could lend me, I could give it a try.

Maybe for now I can disable support for AMDTP in my build. 
Alternatively I could define the bitfield any old way because I'm not 
going to be exercising that protocol at the moment.

Michael D. Crawford
GoingWare Inc. - Expert Software Development and Consulting
http://www.goingware.com/
crawford@goingware.com

     Tilting at Windmills for a Better Tomorrow.




