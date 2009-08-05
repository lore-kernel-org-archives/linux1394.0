Message-ID: <4A78E135.3030601@s5r6.in-berlin.de>
Date: Wed, 05 Aug 2009 03:32:37 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: linux1394.org
References: <20090804155426.GV10404@ltw.loris.tv>	
	<20090804163626.20105.qmail@stuge.se>	
	<4A788798.5050507@s5r6.in-berlin.de>
	<27dd34e60908041457j5fea12b0odfa81222aa72aad2@mail.gmail.com>
In-Reply-To: <27dd34e60908041457j5fea12b0odfa81222aa72aad2@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: linux1394-devel@lists.sourceforge.net, Peter Stuge <peter@stuge.se>, Ben Collins <ben.collins@ubuntu.com>

Dan Dennedy wrote:
> The Subversion repo is not that critical to me as the libraw1394 and
> libiec61883 maintainer. I have a git repo of libraw1394 already on
> dennedy.org. I can push libiec61883 to there as well (minus the svn
> history for now :-( ), and then make sure the wiki has the git pull
> info as well as gitweb links  And then, I can setup a push to
> kernel.org as well. I am out of town for the next couple of days, but
> I can do some things remotely. Other things can wait for my return.
> 
> Can the tarballs be attached to the wiki?

Uploads are disabled there; I could upload via ssh or ask the admins to 
enable uploads.  However, I asked them now whether they would make a 
space for us at their regular {http,ftp,git,gitweb} service like for 
some other lowlevel userspace libraries; see 
http://www.kernel.org/pub/linux/libs/ and the top of 
http://git.kernel.org/.  If we want to make this a long-term solution, 
we could also get you ssh access there.

For those who need a tarball right now, I temporarily copied them to 
user.in-berlin.de/~s5r6/linux1394/lib/.  (See 
http://ieee1394.wiki.kernel.org/index.php/Special:RecentChanges)
Would be nice if somebody with another copy of the original tarballs 
could confirm the md5sums, for the period until Dan is back home or 
linux1394.org comes back.

> There is also still a
> libraw1394 project at SourceForge to which I can upload the tarballs
> for hosting downloads.

Right, it even was already used for libiec61883 too.  BTW, sf.net lists 
Ben and Andreas as libraw1394 project admins; do you as a non-admin 
member(?) have privileges to add project members in case that you want 
to get somebody in to join maintenance duties?
-- 
Stefan Richter
-=====-==--= =--- --=-=
http://arcgraph.de/sr/



