Message-ID: <4CC093B5.7060608@s5r6.in-berlin.de>
Date: Thu, 21 Oct 2010 21:25:41 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: libraw, Mixing 32bits and 64bits
References: <20101021083718.GA6550@Master>
In-Reply-To: <20101021083718.GA6550@Master>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Xavier Oswald <xoswald@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

Xavier Oswald wrote:
> Im developing a 32bits application that use libraw1394 and Im on a 64bits system
> with linux 2.6.32 using the old firewire stack.
> 
> Im wondering if it is possible to mix 32 and 64 bits. Im having lot of trouble
> with a 64bits kernel, when using a 32bits kernel, everything works fine.

When the raw1394 kernel driver was written (and its binary interface created),
nobody considered 32bit userland compatibility on 64bit kernel.  I don't
actually know if such architectures were even already supported by the kernel
at that time.  Hence, this binary interface was broken for this environment
for a long time.

Only relatively late went a according fixes into raw1394, mainly in Linux
2.6.23.  Some functions are still not fixed.  Those for address range mapping
notably.

Which libraw1394 functions do you use?
-- 
Stefan Richter
-=====-==-=- =-=- =-=-=
http://arcgraph.de/sr/



