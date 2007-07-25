From: Dan Dennedy <dan@dennedy.org>
Subject: Re: dvgrab doesn't work on Debian since Linux 2.6.22
Date: Wed, 25 Jul 2007 14:55:29 -0700
References: <200707252320.36169.schanzi_@gmx.de>
In-Reply-To: <200707252320.36169.schanzi_@gmx.de>
MIME-Version: 1.0
Message-Id: <200707251455.29457.dan@dennedy.org>
Content-Type: text/plain;
  charset="utf-8"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Erik Schanze <eriks@debian.org>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>, 432614@bugs.debian.org, 432614-forwarded@bugs.debian.org, linux1394-user@lists.sourceforge.net

On Wednesday 25 July 2007 2:20:35 pm Erik Schanze wrote:
> Hi Dan,
>
> [Please keep 432614-forwarded@bugs.debian.org in CC.]
>
> I'm the Debain Maintainer for dvgrab.
> I have received a bugreport for it. Running dvgrab on
> kernel 2.6.21 works with this warning in syslog:
> " kernel: raw1394: WARNING - Program "dvgrab" uses unsupported
>      isochronous request types which will be removed in a next kernel
>      release
>   kernel: raw1394: Update your software to use libraw1394's newer
>      interface"

Well, then that's a really old version of dvgrab. v2.0 has been out for over 
two years and has stopped using that API. Tell the user to upgrade and stop 
offering a version of dvgrab in your repo that also offers kernel 2.6.21.

BTW, a 3.0 will be out soon.

> Now kernel 2.6.22 is in Debian and the kernel team has disabled
> CONFIG_IEEE1394, thus rendering dvgrab utterly useless with that
> kernel. It will give:
> "raw1394 - failed to get handle: No such file or directory.".

I recommend that users stop using distributions that exclusively include a 
replacement subsystem that is known to break or be incomplete on the majority 
of the applications for the majority of the users of that subsystem!!

Please open a bug with the Debian kernel team. The firewire subsystem, while 
nice progress so far, is too imature; there is nothing dvgrab can do to 
rectify that.

> What could I do to get dvgrab working again? There is a new
> module /lib/modules/2.6.22-1-686/kernel/drivers/firewire/firewire-ohci.ko.
> But I have no idea how it works with dvgrab.
>
> Could you please enlighten me?

I have read some messages from people that says it works, but on my system, 
the isochronous functions of the firewire subsystem do not work at all. I am 
sorry I am not able to help you. 

-- 
+-DRD-+



