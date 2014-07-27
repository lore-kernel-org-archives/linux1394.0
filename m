Date: Sun, 27 Jul 2014 15:14:27 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: VT6315 Initialization
Message-ID: <20140727151427.61a279dc@kant>
In-Reply-To: <20140726010804.6d1a9d2c@kant>
References: <20140725145905.GA13582@trinnov.com> <20140726010804.6d1a9d2c@kant>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Remy Bruno <remy-fw@remy.trinnov.com>
Cc: linux1394-devel@lists.sourceforge.net

On Jul 26 Stefan Richter wrote:
> Could it be that the remote node is the culprit?

Worded more precisely:  Could the way how the remote node and
firewire-core's node management/ bus management interact be the issue
here?  If so, the particular card would play no role or only a minor role
(by way of slightly different timing at the phy level perhaps).  ---  As
noted, I have been observing issues with Saffire PRO 24 for some time now
whose end result somewhat resemble the result of the failures you
describe.  Until now I probably haven't asked myself whether
firewire-core's bus management is a factor with my Saffire's issue.
-- 
Stefan Richter
-=====-====- -=== ==-==
http://arcgraph.de/sr/



