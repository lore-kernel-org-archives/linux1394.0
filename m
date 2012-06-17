Date: Sun, 17 Jun 2012 19:41:00 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH 2/2] firewire: ohci: initialize multiChanMode bits after
	reset
Message-ID: <20120617194100.67eb38d4@stein>
In-Reply-To: <4FD8F820.1050605@ladisch.de>
References: <4FD8F7E8.2050902@ladisch.de>
	<4FD8F820.1050605@ladisch.de>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net

On Jun 13 Clemens Ladisch wrote:
> OHCI 1.1 says:
> | Since the value of this bit is undefined after reset in all IR
> | contexts, software shall initialize this bit to zero in all contexts
> | whether or not active to maintain the exclusive nature of this bit.

This and patch 1/2 have been committed to linux1394.git.
-- 
Stefan Richter
-=====-===-- -==- =---=
http://arcgraph.de/sr/



