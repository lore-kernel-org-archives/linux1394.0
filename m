From: Jody McIntyre <scjody@modernduck.com>
Subject: Re: RFC: remove speed map?
Message-ID: <20051107204226.GR14318@conscoop.ottawa.on.ca>
References: <436FB21F.5000009@s5r6.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <436FB21F.5000009@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Nov  7 12:44:09 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Mon, Nov 07, 2005 at 08:59:27PM +0100, Stefan Richter wrote:

> C) ieee1394 core uses an internal list of working speeds. The SPEED_MAP
>    CSRs are not provided anymore. The new speed list is not accessible
>    from outside the core either.

I'm fine with this.  Applications should be getting speeds from the bus
info block..

I also don't think it needs to be a feature removal.

Jody



