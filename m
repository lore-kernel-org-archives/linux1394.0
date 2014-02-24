Date: Tue, 25 Feb 2014 00:22:56 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH 5/5] firewire: core: Remove alloc/OOM message
Message-ID: <20140225002256.0eba0859@stein>
In-Reply-To: <1393278115-4269-6-git-send-email-peter@hurleysoftware.com>
References: <1393278115-4269-1-git-send-email-peter@hurleysoftware.com>
	<1393278115-4269-6-git-send-email-peter@hurleysoftware.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Peter Hurley <peter@hurleysoftware.com>
Cc: linux1394-devel@lists.sourceforge.net

On Feb 24 Peter Hurley wrote:
> The out-of-memory message in build_tree() is redundant with
> mm log messages.

Thanks, this one escaped when I removed a few of such messages last year.
-- 
Stefan Richter
-=====-====- --=- ==--=
http://arcgraph.de/sr/



