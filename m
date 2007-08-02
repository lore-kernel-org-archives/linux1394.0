Date: Thu, 2 Aug 2007 10:26:23 +0200
From: Olaf Hering <olh@suse.de>
Subject: Re: 2.6.22: oops in sbp2_remove_device
Message-ID: <20070802082622.GA28213@suse.de>
References: <20070801175718.GA19589@suse.de>
	<tkrat.f4fe19cd6ad9843d@s5r6.in-berlin.de>
	<20070801231703.GA25672@suse.de>
	<46B151CE.4000204@s5r6.in-berlin.de>
MIME-Version: 1.0
In-Reply-To: <46B151CE.4000204@s5r6.in-berlin.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

On Thu, Aug 02, Stefan Richter wrote:

> Olaf Hering wrote:
> > On Wed, Aug 01, Stefan Richter wrote:
> >> Revert commit 0555659d63c285ceb7ead3115532e1b71b0f27a7 from 2.6.22-rc1.
> 
> > This change fixes the oops, and I can access the drive again.
> 
> Did it oops always or only sometimes?

It happens every time.



