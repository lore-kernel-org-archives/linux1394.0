Subject: Re: SVN trouble
From: Benjamin Herrenschmidt <benh@kernel.crashing.org>
In-Reply-To: <20030307130055.GA1475@phunnypharm.org>
References: <1046973405.959.8.camel@paragon.slim>
	 <20030306181239.GA722@phunnypharm.org>
	 <1047032514.3660.5.camel@paragon.slim>
	 <20030307130055.GA1475@phunnypharm.org>
Message-Id: <1047291565.19500.22.camel@zion.wanadoo.fr>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Mar 10 02:19:04 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

On Fri, 2003-03-07 at 14:00, Ben Collins wrote:

> 0.18 is new enougg. Just use the correct URL for checking out the repo.

Here, using 0.18.1 from debian sid (on ppc)

benh@zion:~/kernels$ svn checkout svn://svn.linux1394.org/ieee1394/trunk ieee1394
 
svn_error: #21080 : <Bad URL passed to RA layer>
  Unrecognized URL scheme: svn://svn.linux1394.org/ieee1394/trunk

If I so svn --version, it shows :

* ra_svn : Module for accessing a repository using the svn network protocol.
  - handles 'svn' schema

What's wrong ?

Ben.




