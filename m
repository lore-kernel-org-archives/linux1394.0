From: Erik Andersen <andersen@codepoet.org>
Subject: Re: sbp2 and bad sectors don't mix
Message-ID: <20030425082913.GA22389@codepoet.org>
Reply-To: andersen@codepoet.org
References: <20030425053053.GA20202@codepoet.org> <20030425081307.GB417@phunnypharm.org>
Mime-Version: 1.0
In-Reply-To: <20030425081307.GB417@phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Apr 25 01:30:04 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

On Fri Apr 25, 2003 at 04:13:07AM -0400, Ben Collins wrote:
> On Thu, Apr 24, 2003 at 11:30:53PM -0600, Erik Andersen wrote:
> > I have an old 2 GB IDE drive that I know has some bad physical
> > sectors on it.  I keep it around since it is good for testing
> > error handling.  Well I stuck it into a firewire box this evening
> > and was doing a plain old 'dd', and the instant it hit a bad
> > sector, the kernel crashed dead dead dead.  I had been in X at
> > the time and after rebooting, nothing was in the syslog.  Bummer.
> > 
> > So I hooked up a serial cable and repeated the experiment, and
> > got this oops.  I am using the latest linux-2.4 branh of the 1394 
> > code, which I last updated on Monday.
> 
> Update the svn src again please. Somehow the use_new_eh_code flag got
> removed (no doubt by some of my commits) and I think you hit an empty
> error handler for the old style code.

Will do right away and I'll report back shortly,

 -Erik

--
Erik B. Andersen             http://codepoet-consulting.com/
--This message was written using 73% post-consumer electrons--



