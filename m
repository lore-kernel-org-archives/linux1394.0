Sender: Tejun Heo <htejun@gmail.com>
Date: Fri, 21 Feb 2014 11:57:30 -0500
From: Tejun Heo <tj@kernel.org>
Subject: Re: [PATCH 4/9] firewire: don't use PREPARE_DELAYED_WORK
Message-ID: <20140221165730.GA10929@htj.dyndns.org>
References: <1392929071-16555-5-git-send-email-tj@kernel.org>
	<5306AF8E.3080006@hurleysoftware.com>
	<20140221015935.GF6897@htj.dyndns.org>
	<5306B4DF.4000901@hurleysoftware.com>
	<20140221021341.GG6897@htj.dyndns.org>
	<5306E06C.5020805@hurleysoftware.com>
	<20140221100301.GA14653@mtj.dyndns.org>
	<53074BE4.1020307@hurleysoftware.com>
	<20140221130614.GH6897@htj.dyndns.org>
	<5307849A.9050209@hurleysoftware.com>
MIME-Version: 1.0
In-Reply-To: <5307849A.9050209@hurleysoftware.com>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Peter Hurley <peter@hurleysoftware.com>
Cc: laijs@cn.fujitsu.com, linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org, linux1394-devel@lists.sourceforge.net, target-devel@vger.kernel.org

Yo,

On Fri, Feb 21, 2014 at 11:53:46AM -0500, Peter Hurley wrote:
> Ok, I can do that. But AFAIK it'll have to be an smp_rmb(); there is
> no mb__after unlock.

We do have smp_mb__after_unlock_lock().

> [ After thinking about it some, I don't think preventing speculative
>   writes before clearing PENDING if useful or necessary, so that's
>   why I'm suggesting only the rmb. ]

But smp_mb__after_unlock_lock() would be cheaper on most popular
archs, I think.

Thanks.

-- 
tejun



