Message-ID: <461AD7DB.9030407@s5r6.in-berlin.de>
Date: Tue, 10 Apr 2007 02:18:35 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: patch ieee1394-rwsem-removal.patch added to gregkh-2.6 tree
References: <20070409230425.22546D27A75@imap.suse.de>
In-Reply-To: <20070409230425.22546D27A75@imap.suse.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: gregkh@suse.de
Cc: greg@kroah.com, linux1394-devel@lists.sourceforge.net, bcollins@debian.org

gregkh@suse.de wrote:
> The subsystem rwsem is not used by the driver core at all, so the use of
> it in the ieee1394 code doesn't make any sense.  They might possibly
> want to use a local lock, but as most of these operations are already
> protected by a local lock, it really doesn't look like it would be
> needed.

This will clash with "ieee1394: deserialize nodemgr between several
hosts", currently in -mm.
http://git.kernel.org/?p=linux/kernel/git/ieee1394/linux1394-2.6.git;a=commitdiff;h=d7b358d78721c9759fda399e36f5b8fd076ad28d
I will revert that.

(When) do you plan to send ieee1394-rwsem-removal.patch upstream?  Or
would you prefer me to prepare something for the next merge window which
replaces both of these patches?
-- 
Stefan Richter
-=====-=-=== -=-- -=-=-
http://arcgraph.de/sr/



