Subject: Re: md5sum avaliability?
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <20050528045721.325946a5@localhost>
References: <20050528045721.325946a5@localhost>
Message-Id: <1117307591.29149.2.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat May 28 12:14:46 2005
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Chris White <chriswhite@gentoo.org>
Cc: linux1394-devel@lists.sourceforge.net

On Sat, 2005-05-28 at 04:57 +0900, Chris White wrote:
> I was wondering if there was an official list of md5sums for the
> various linux1394 packages.  I'm trying to package libiec61883 for
> Gentoo, but I like to get ahold of some form of archive verification
> before proceeding, to ensure package sanity, and make sure the source
> code was not maliciously altered (while rare, I've seen it happen
> enough to not take chances).  I checked the mailing lists and didn't
> see any sort of annoucements with md5sums referenced in them.  If I'm
> wrong, please point me in the right direction.  Thank you ahead of
> time.

I just added them as:
http://linux1394.org/dl/libraw1394-1.2.0.tar.gz.md5sum
and 
http://linux1394.org/dl/libiec61883-1.0.0.tar.gz.md5sum

I created them using the tarballs on my harddrive that I uploaded to the
site--not by downloading the existing tarballs at linux1394.org. Then, I
downloaded each tarball and md5sum and checked them with md5sum --check.





