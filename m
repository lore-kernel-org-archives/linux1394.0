Date: Fri, 9 Jan 2009 21:17:18 +0000
From: Alan Cox <alan@localhost>
Subject: Re: [PATCH post 2.6.28] firewire: core: fix sleep in atomic context
	due to driver core change
Message-ID: <20090109211718.48a7a4a6@localhost>
In-Reply-To: <tkrat.34f28fe71f678057@s5r6.in-berlin.de>
References: <496798FE.8030900@s5r6.in-berlin.de>
	<tkrat.34f28fe71f678057@s5r6.in-berlin.de>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: Greg Kroah-Hartman <gregkh@suse.de>, linux1394-devel@lists.sourceforge.net, Jay Fenlason <fenlason@redhat.com>, Kay Sievers <kay.sievers@vrfy.org>, linux-kernel@vger.kernel.org

On Fri, 9 Jan 2009 20:49:37 +0100 (CET)
Stefan Richter <stefanr@s5r6.in-berlin.de> wrote:

> Due to commit 2831fe6f9cc4e16c103504ee09a47a084297c0f3, "driver core:
> create a private portion of struct device", device_initialize() can no
> longer be called from atomic contexts.

I don't see why this is neccessary or appropriate - the original commit
needs to be pulled and the private area allocation rethought.



