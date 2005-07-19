From: Hakan Ardo <hakan@debian.org>
Subject: Re: 1394b Fiber Optic
Message-ID: <20050719113055.GD26516@kalle.ardoe.net>
References: <20050713142931.GK32480@kalle.ardoe.net> <42D5B8DC.4080008@s5r6.in-berlin.de> <20050714101511.GO32480@kalle.ardoe.net> <42D6CCED.1060903@s5r6.in-berlin.de> <20050715121943.GA26787@kalle.ardoe.net> <42D84219.70406@s5r6.in-berlin.de> <20050718073217.GC26787@kalle.ardoe.net> <42DBFCE9.4060603@s5r6.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <42DBFCE9.4060603@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jul 19 04:32:46 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Mon, Jul 18, 2005 at 09:03:05PM +0200, Stefan Richter wrote:
> 
> The stupid thing is, you get the bus options from the link layer controller,
> not from the PHY. That means there are two options to deal with this kind of
> devices: We could always fetch the bus options at S100, or try to fetch them
> at PHY speed and retry at S100 if that fails. I vote for the former since it
> does not really matter WRT bandwidth consumption whether we do that one
> quadlet read per node at S100 or at max speed.

OK, so where is the bus options red?

-- 
Hakan Ardo



