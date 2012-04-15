Subject: Re: [PATCH 0/2] sbp-target: cleanup after merge into single file
From: "Nicholas A. Bellinger" <nab@linux-iscsi.org>
In-Reply-To: <20120415011151.55d14826@stein>
References: <1334366583.12540.12.camel@haakon2.linux-iscsi.org>
	<1334394746-31738-1-git-send-email-bootc@bootc.net>
	<1334439895.12540.65.camel@haakon2.linux-iscsi.org>
	<20120415011151.55d14826@stein>
Date: Sat, 14 Apr 2012 18:22:12 -0700
Message-ID: <1334452932.12540.68.camel@haakon2.linux-iscsi.org>
Mime-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org, target-devel@vger.kernel.org, agrover@redhat.com

On Sun, 2012-04-15 at 01:11 +0200, Stefan Richter wrote:
> On Apr 14 Nicholas A. Bellinger wrote:
> > Also, it looks like Stefan has a few more comments from the last round
> > of review..
> 
> Don't consider them blocking.  I would welcome it if the code gets merged
> soon, it looks very nice and maintainable.  The card state <-> session
> state interactions which I was wondering about will be more comfortable for
> me to investigate when it is in mainline; I believe there is no urgency
> for me to look into that.  Other obscure but simple things like making use
> of memory alignment guarantees from firewire-core are more effectively
> addressed if I can send patches rather than comments.

<nod>  In that case, I'll go ahead and add your Acked-by to the initial
merge commit for sbp-target that will be appearing in
target-pending/for-next-merge shortly.

Thanks Stefan!

--nab






