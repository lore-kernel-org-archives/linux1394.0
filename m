From: Matthias =?iso-8859-1?q?H=E4nel?= <matthias@php-site.de>
Subject: Re: Rules for Dropping packages?
References: <200505122049.47497.matthias@php-site.de>
In-Reply-To: <200505122049.47497.matthias@php-site.de>
MIME-Version: 1.0
Message-Id: <200505151708.46087.matthias@php-site.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun May 15 08:08:58 2005
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi,

> today I realized probably a conceptional problem in the raw1394
> infrastructure. What happens if raw1394_loop_iterate isn't called
> frequently enough? In my case ARM (async transfer) feature + FCP handling
> it seems to acumulate the incomming packages in some kind of a queue inside
> the Raw1394 kernel mode driver. Do you think it is the right way? In my
> opinion there should be a hyphenation point. How about dropping some entire
> buffers? The problem with the current implementation is after beeing pretty
> slowly the PC starts to write these buffers to disk and then it never
> returns. So the computer becomes unusable. The same behaviour is the case
> if some you try to debug raw1394 code with gdb. The entire user space
> process is halted by SIGINT and the kernel driver goes on with data
> acquisition and the buffers are still filled. My software is build on top
> of the libraw1394 and it uses a Thread to call raw1394_loop_iterate. This
> thread is gone to sleep in this case, too. Any ideas for this problem?
> Maybe I am doing something wrong.

I wrote a patch to raw1394.c that restricts the incomming packages to some 
amount of packages in my current case it is 32 MB. I used almost the same 
package dropping mechanism as the isochronous transfer. Actually, I think we 
don't have any chance to workaround this problem as to drop some packages 
otherwise PC may lock up in some cases. It's not a real lock up but a 
statical swapping to disk. The only way to get out of this is to unplug the 
device and to wait until the data was read back ;) I don't think it is good 
in all cases. Maybe it is good to make a switch in raw1394 and libraw1394 to 
distinguish witch version is used. What is your opinion about this?

best regards
Matthias 



