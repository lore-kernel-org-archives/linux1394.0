Message-ID: <59ad55d30706131552l1bbc66ffq286d29c2bc1e69ff@mail.gmail.com>
Date: Wed, 13 Jun 2007 18:52:21 -0400
From: "=?UTF-8?Q?Kristian_H=C3=B8gsberg?=" <krh@bitplanet.net>
Sender: hoegsberg@gmail.com
Subject: Re: My initial juJu testing results
In-Reply-To: <467068F5.8060007@s5r6.in-berlin.de>
MIME-Version: 1.0
References: <200706122233.40989.dan@dennedy.org>
	<466F92FC.501@s5r6.in-berlin.de> <200706131428.21994.dan@dennedy.org>
	<467068F5.8060007@s5r6.in-berlin.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Dan Dennedy <dan@dennedy.org>

On 6/13/07, Stefan Richter <stefanr@s5r6.in-berlin.de> wrote:
> Dan Dennedy wrote:
> > On Tuesday 12 June 2007 11:47:24 pm Stefan Richter wrote:
> >> Dan Dennedy wrote:
> >>> I am using the juju branch of the linux1394-2.6 git repo (2.6.21-rc3)
> >> I didn't update the Juju branch anymore since it was pulled by Linus
> >
> > The libraw1394 juju branch does not work with the master branch (API
> > incompatibile) of the linux1394-2.6 repo.
>
> There were some last-minute ABI changes, yes...  I didn't realize they
> were incompatible on x86.  Or is it just that headers aren't found due
> to file renames?  I haven't used the userspace ABI myself yet, sorry.
> It is supposed to remain stable from 2.6.22 on though, API/ABI-wise.

I just updated the juju branch to work with those bitfield changes.
I've pushed the change, and it's a pretty simple change, but I haven't
tested it since I'm not in the office today and don't have a lot of
firewire equipment here.  But at least it now compiles against Linus'
kernel.

You can specify --with-juju-dir=$HOME/src/linux-2.6/include, for
example, to get it to pick up headers from a kernel tree in your home
dir.

cheers,
Kristian



