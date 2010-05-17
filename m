Message-ID: <4BF10F08.20204@ladisch.de>
Date: Mon, 17 May 2010 11:40:24 +0200
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: An API deficiency
References: <20100511161302.GB11700@redhat.com>	<4BE99E10.9090203@s5r6.in-berlin.de>
	<20100511190400.GA17282@redhat.com> <4BEA5C30.5030202@ladisch.de>
	<4BEA6266.7060105@s5r6.in-berlin.de>
In-Reply-To: <4BEA6266.7060105@s5r6.in-berlin.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Jay Fenlason <fenlason@redhat.com>

Stefan Richter wrote:
> Clemens Ladisch wrote:
>> Jay Fenlason wrote:
>>> As a user, I'm still annoyed about having to open the device multiple
>>> times in order to stream data in both directions, and having to close
>>> and reopen the device in order to change what ISO channel I stream on.
>> 
>> These restrictions are not consequences of the cdev API, so it shouldn't
>> be to hard to change iso contexts to be managed with struct
>> client_resource.
> 
> Jay sent a patch a while ago that implements multiple iso contexts per FD.
> http://user.in-berlin.de/~s5r6/linux1394/work-in-progress/firewire-multiple-iso-dma-contexts.patch

Okay, patches with IDR following.

> > Stefan, would you accept such a patch?
> 
> It would make the API more logical and easier to use.  But the diffstat
> is another factor.

 include/linux/firewire-cdev.h |   13 +
 drivers/firewire/core-cdev.c  |  312 ++++++++++++++++++++++++++--------
 2 files changed, 254 insertions(+), 71 deletions(-)



