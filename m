Message-ID: <460CE0F5.1030803@jenoptik.com>
Date: Fri, 30 Mar 2007 12:05:41 +0200
From: Christian Steineck <christian.steineck@jenoptik.com>
MIME-Version: 1.0
Subject: Re: raw1394 on juju
References: <460C27C1.9070002@s5r6.in-berlin.de>
In-Reply-To: <460C27C1.9070002@s5r6.in-berlin.de>
Content-Type: text/plain; charset="ISO-8859-1"; format=flowed
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Very cool - thanks.

But could it be, that this snapshot lacks the juju stuff? ^^ Or have I=20
something missed here.

ciao

Christian

Stefan Richter schrieb:
>
> ------------------------------------------------------------------------
>
> Betreff:
> Re: raw1394 on juju
> Von:
> "Kristian H=F8gsberg" <krh@bitplanet.net>
> Datum:
> Thu, 29 Mar 2007 13:22:28 -0400
> An:
> "Stefan Richter" <stefanr@s5r6.in-berlin.de>
>
> An:
> "Stefan Richter" <stefanr@s5r6.in-berlin.de>
>
>
> On 3/29/07, Kristian H=F8gsberg <krh@bitplanet.net> wrote:
> ...
>> > PS: Unless Kristian will do so himself, I'll try to set up a daily
>> > tarball upload to my website circa next week.
>>
>> I have a small script to do tarballs in the post-update hook, I'll
>> just setup that and copy them to my public_html.
>
> OK, done, check out
>
>  http://people.freedesktop.org/~krh/libraw1394-snapshot.tar.gz
>
> It's updated whenever I push to the git repo.  You can get the commit
> the archive is based on by saying
>
>  gzip -cd libraw1394-snapshot.tar.gz | git-get-tar-commit-id
>
> so be sure to mention which version you're using if^W when you run
> into trouble :)
>
> Kristian






