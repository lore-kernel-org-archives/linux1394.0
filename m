Date: Tue, 11 Mar 2014 10:48:08 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH] firewire: Fix unsafe 64-bit timestamp
Message-ID: <20140311104808.0afafc42@stein>
In-Reply-To: <20140311103901.2c071b15@stein>
References: <1394497764-10844-1-git-send-email-peter@hurleysoftware.com>
	<20140311103901.2c071b15@stein>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Peter Hurley <peter@hurleysoftware.com>
Cc: linux1394-devel@lists.sourceforge.net

On Mar 11 Stefan Richter wrote:
>   - Similar in core-card.c::br_work, but there are additional questions:
>     Does reset_bus need to be made generation safe?  If yes, how, and what
>     about rescheduling br_work?

I suspect we cannot get enough assistance from the lowlevel driver to
make reset_bus truly generation safe.
-- 
Stefan Richter
-=====-====- --== -=-==
http://arcgraph.de/sr/



