From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: Hanging on 2.4.21-pre7 ?
Message-ID: <20030416123531.A31880@morpheus>
References: <Pine.LNX.4.53.0304151817400.9447@nemesis.cs.yorku.ca> <20030416113829.A31493@morpheus> <Pine.LNX.4.53.0304161140450.17218@nemesis.cs.yorku.ca> <20030416115951.A31618@morpheus> <Pine.LNX.4.53.0304161218360.17218@nemesis.cs.yorku.ca>
Mime-Version: 1.0
In-Reply-To: <Pine.LNX.4.53.0304161218360.17218@nemesis.cs.yorku.ca>; from hogue@cs.yorku.ca on Wed, Apr 16, 2003 at 12:22:12PM -0400
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Apr 16 09:36:10 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Andrew Hogue <hogue@cs.yorku.ca>
Cc: linux1394-devel@lists.sourceforge.net

* Andrew Hogue (hogue@cs.yorku.ca) wrote:
> How should I start debugging this?

We need to find out more about where the hang/crash occurs.

- try 'strace' on your capture program; see where it hangs; perhaps it
might be during an ioctl() call to video1394. (hopefully the problem
is induced from user context; if it is triggered by an interrupt then
it will be harder to track down)

- try 'ps -o wstat,chan' on the hung program to see what state it is
in (R? D? S?) and what it's waiting for in the kernel

- check your logs for kernel oopses or anything else suspicious (if
you don't see anything at first, try recompiling the ieee1394 modules
with "excessive debugging output" enabled)

Another solution might be to use the new rawiso generic isochronous
API rather than video1394. Are you using an existing capture program
or is it something you wrote yourself?

Regards,
Dan



