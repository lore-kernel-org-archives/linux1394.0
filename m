Message-ID: <59ad55d30703300751j17b47588kf51a6c9cbf060696@mail.gmail.com>
Date: Fri, 30 Mar 2007 10:51:59 -0400
From: "=?UTF-8?Q?Kristian_H=C3=B8gsberg?=" <krh@bitplanet.net>
Sender: hoegsberg@gmail.com
Subject: Re: raw1394 on juju
In-Reply-To: <460CF1D0.2010200@s5r6.in-berlin.de>
MIME-Version: 1.0
References: <460C27C1.9070002@s5r6.in-berlin.de>
	<460CE0F5.1030803@jenoptik.com> <460CF1D0.2010200@s5r6.in-berlin.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On 3/30/07, Stefan Richter <stefanr@s5r6.in-berlin.de> wrote:
> Christian Steineck wrote:
> > But could it be, that this snapshot lacks the juju stuff? ^^ Or have I
> > something missed here.
> >>  http://people.freedesktop.org/~krh/libraw1394-snapshot.tar.gz
>
> Kristian (the one with the K), you should take the snapshot after
> checking out the juju branch.

It's simpler than that... this is what I have in
libraw1394.git/hooks/post-update:

git-archive --format=tar --prefix=libraw1394/ HEAD | gzip -c >
$HOME/public_html/libraw1394-snapshot.tar.gz

so I just need to change HEAD to juju and it'll do the right thing.
That should work now, but I changed the tarball name to
libraw1394-juju-snapshot.tar.gz.

> Or maybe simpler & safer, move the
> original aside into an origin branch and put the juju addons into master.

I think the current layout is fine - the repo as is also works as a
git mirror for the svn repo, and as such it's confusing if 'master'
isn't the same as svn trunk.  Also, having the juju work on a branch
called juju immediately conveys what's going on there.

Kristian



