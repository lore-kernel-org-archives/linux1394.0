From: Jeff Garzik <jgarzik@pobox.com>
Subject: Re: 2.6.0-test1-mm1: bad: scheduling while atomic! after removing ohci1394 module
Message-ID: <20030716164506.GD5628@gtf.org>
References: <20030716180855.22d4a4f4.philippe.gramoulle@mmania.com> <20030716163648.GO685@phunnypharm.org>
Mime-Version: 1.0
In-Reply-To: <20030716163648.GO685@phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jul 16 09:46:02 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Philippe Gramoull? <philippe.gramoulle@mmania.com>, linux-kernel@vger.kernel.org, Linux IEEE 1394 Devel Mailing List <linux1394-devel@lists.sourceforge.net>

On Wed, Jul 16, 2003 at 12:36:48PM -0400, Ben Collins wrote:
> So is kill_proc() bad while atomic, e.g. when a module is being removed?
> I'll look into it.

hmmm, that's a big strange.  During ->remove and module unload, you can
schedule and sleep.

	Jeff





