From: Hugo Villeneuve <hugo@hugovil.com>
Subject: Re: [libiec61883] amdtp receive using the rawiso API
In-reply-to: <22310.64.6.108.100.1102370548.squirrel@www.dennedy.org>
Message-id: <20041206230837.60b638fd.hugo@hugovil.com>
MIME-version: 1.0
References: <20041205232033.748587fa.hugo@hugovil.com>
 <22310.64.6.108.100.1102370548.squirrel@www.dennedy.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Dec  6 20:09:52 2004
Content-type: text/plain; charset="US-ASCII"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: dan@dennedy.org

On Mon, 6 Dec 2004 17:02:28 -0500 (EST)
<dan@dennedy.org> wrote:

> Hugo wrote:
> > 	My audio recording device doesn't work anymore when using r35 of
> > 	libiec61883, which has been converted to use the rawiso API.
> > 	Basically, the problem I'm having is that the AM824 label is 0xFF,
> > 	instead of 0x40 (or 0x40 to 0x42). I will investigate more and keep
> > 	you informed on that.
> 
> OK, please bear in mind that I do not have an audio device against which
> to test, so I am relying upon you or Kristian to finalize this. Also, keep
> in mind when debugging that a key difference between the old raw1394 iso
> receive callback and the new one is that the old supplies the iso header
> as part of the data and the new one does not, rather it parses the header
> for you and supplies the fields as parameters on the callback. Along the
> same lines, the data pointer before was a pointer to quadlet and now it is
> pointer to byte. I tried to accomodate these changes, and I will review my
> code tonight.

Here is a dump of what I'm getting:

libiec61883 debug: len = 264
libiec61883 debug:   cip[0] = 0x02080038
libiec61883 debug:   cip[1] = 0x9002C7C6
libiec61883 debug:   data[000] = 0xFFFFFD10
libiec61883 debug:   data[001] = 0xFFFFFFC9
libiec61883 debug:   data[002] = 0xFFFFFFE3
libiec61883 debug:   data[003] = 0x42000032
libiec61883 debug:   data[004] = 0x42000071
libiec61883 debug:   data[005] = 0x42000050
libiec61883 debug:   data[006] = 0x4200004C
libiec61883 debug:   data[007] = 0x42000062
libiec61883 debug:   data[008] = 0xFFFFFBBC
libiec61883 debug:   data[009] = 0x42000025
libiec61883 debug:   data[010] = 0xFFFFFFC7
libiec61883 debug:   data[011] = 0x4200007A
libiec61883 debug:   data[012] = 0x42000055
libiec61883 debug:   data[013] = 0x42000004
libiec61883 debug:   data[014] = 0xFFFFFFE0
libiec61883 debug:   data[015] = 0x420000A6
libiec61883 debug:   data[016] = 0xFFFFFC18
libiec61883 debug:   data[017] = 0x4200009D
libiec61883 debug:   data[018] = 0x4200001B
libiec61883 debug:   data[019] = 0xFFFFFFEE
libiec61883 debug:   data[020] = 0xFFFFFFC5
libiec61883 debug:   data[021] = 0xFFFFFFB8
libiec61883 debug:   data[022] = 0x420000A4
libiec61883 debug:   data[023] = 0x4200000A
libiec61883 debug:   data[024] = 0xFFFFF9E0
libiec61883 debug:   data[025] = 0x42000009
libiec61883 debug:   data[026] = 0x42000083
libiec61883 debug:   data[027] = 0x4200001A
libiec61883 debug:   data[028] = 0xFFFFFFC5
libiec61883 debug:   data[029] = 0xFFFFFFDC
libiec61883 debug:   data[030] = 0x4200006C
libiec61883 debug:   data[031] = 0x4200009E
libiec61883 debug:   data[032] = 0xFFFFFDC1
libiec61883 debug:   data[033] = 0xFFFFFFFD
libiec61883 debug:   data[034] = 0xFFFFFFD7
libiec61883 debug:   data[035] = 0xFFFFFFDA
libiec61883 debug:   data[036] = 0x420000B9
libiec61883 debug:   data[037] = 0x420000BC
libiec61883 debug:   data[038] = 0x42000060
libiec61883 debug:   data[039] = 0x42000006
libiec61883 debug:   data[040] = 0xFFFFFE51
libiec61883 debug:   data[041] = 0xFFFFFF41
libiec61883 debug:   data[042] = 0x4200001B
libiec61883 debug:   data[043] = 0xFFFFFF8A
libiec61883 debug:   data[044] = 0x42000040
libiec61883 debug:   data[045] = 0x4200003C
libiec61883 debug:   data[046] = 0x420000AC
libiec61883 debug:   data[047] = 0xFFFFFFBE
libiec61883 debug:   data[048] = 0x42000075
libiec61883 debug:   data[049] = 0x42000011
libiec61883 debug:   data[050] = 0xFFFFFFEB
libiec61883 debug:   data[051] = 0xFFFFFFAA
libiec61883 debug:   data[052] = 0xFFFFFFE0
libiec61883 debug:   data[053] = 0xFFFFFFA0
libiec61883 debug:   data[054] = 0x42000080
libiec61883 debug:   data[055] = 0x42000052
libiec61883 debug:   data[056] = 0x42000025
libiec61883 debug:   data[057] = 0x42000019
libiec61883 debug:   data[058] = 0xFFFFFFFF
libiec61883 debug:   data[059] = 0x4200006E
libiec61883 debug:   data[060] = 0x42000014
libiec61883 debug:   data[061] = 0xFFFFFFE0
libiec61883 debug:   data[062] = 0xFFFFFFD8
libiec61883 debug:   data[063] = 0x4200004A

The length is Ok, as well as the CIP headers. Some of the data
quadlets are Ok (the ones starting with 0x42), but I don't know
where the ones starting with 0xFF are coming from...

I may have to look into raw1394 to see where the problem is.

Hugo.

-- 
------------------
 Hugo Villeneuve

 hugo@hugovil.com
 www.hugovil.com
------------------



