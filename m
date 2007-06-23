Date: Sat, 23 Jun 2007 20:56:26 +0200
From: Olaf Hering <olh@suse.de>
Subject: Re: [RFT PATCH] firewire: descriptor.data_address is little endian
Message-ID: <20070623185626.GA19186@suse.de>
References: <11805663954198-git-send-email-krh@redhat.com>
	<20070623174746.GA18829@suse.de>
	<tkrat.3b45d6be963f1c94@s5r6.in-berlin.de>
MIME-Version: 1.0
In-Reply-To: <tkrat.3b45d6be963f1c94@s5r6.in-berlin.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: Kristian =?utf-8?B?SMO4Z3NiZXJn?= <krh@redhat.com>, linux1394-devel <linux1394-devel@lists.sourceforge.net>

On Sat, Jun 23, Stefan Richter wrote:

> On 23 Jun, Olaf Hering wrote:
> > With 2aef469a35a273609beaa7094d5a07c1f6d75285 reverted, the sbp2 disks
> > are discovered again on my PowerMac G5 Dual Core.
> ...
> > With plain Linus tree, I run into
> > giving up on config rom for node id %x
> 
> How about the following?  It's poking in the dark, but...

Yes, this helps.



