From: Dan Dennedy <dan@dennedy.org>
Subject: Re: Bug#279094: kino: Doesn't use its own settings
Date: Sat, 9 Dec 2006 14:09:52 -0800
References: <200612021009.36226.dan@dennedy.org>
	<59ad55d30612081658o242deab8p442b1f4c36f57221@mail.gmail.com>
In-Reply-To: <59ad55d30612081658o242deab8p442b1f4c36f57221@mail.gmail.com>
MIME-Version: 1.0
Message-Id: <200612091409.52774.dan@dennedy.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kristian =?utf-8?q?H=C3=B8gsberg?= <krh@bitplanet.net>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Friday 08 December 2006 16:58, Kristian H=C3=B8gsberg wrote:
> Hi Dan,
>
> Hehe, with that response, I'm curious to hear what you thing about
> replacing the stack? ;)

At first, I thought, what is he asking about? I have been working so hard o=
n=20
readying Kino 1.0 release for end-of-year that I have neglected the linux13=
94=20
mailing list. So, I went into that mail folder to catch up...

I do not like to make small changes for a special case that has a large=20
impact. However, I recognize certain limitations, complexities, or messines=
s=20
necessitates large changes. This time period is a crossroad because not onl=
y=20
has Linux1394 reached some level of maturity and usefulness, but so has Kin=
o.=20
However, they both have some baggage and cancer. (Kino 1.0 is essentially a=
n=20
end-of-life, no further active development.)

I am all for replacements as long as there is a liberal transition period.=
=20
Therefore, I recommend proceeding with some caution with the handling of th=
e=20
transition. The body of code that is currently Linux1394 represents a form =
of=20
knowledge base and a codification of a very distributed quality assurance=20
process. Bear in mind that since there is no test "lab" for Linux1394, we=20
rely upon many users with many devices over a long period of time to=20
comprehensively stabilize things.

> On 12/2/06, Dan Dennedy <dan@dennedy.org> wrote:
> > <http://bugs.debian.org/cgi-bin/bugreport.cgi?bug=3D282967>
> >
> > I can confirm that Kino's Preferences/IEEE 1394/dv1394 Device entry
> > widget is *only* for dv1394 and not raw1394 by design because, of cours=
e,
> > libraw1394 has /dev/raw1394 hardcoded.
> >
> > I think it is very reasonable to offer an environment variable to
> > override this hardcoded default. Thank you for the suggestion. Just for
> > giggles, I am going to show you a short-sighted response I had prepared
> > before reading Daniel's suggestion. Remember, I no longer feel this way,
> > and I just include it for our enjoyment :-) ...
> >
> > I do not believe in offering this flexibility because it creates support
> > headaches. Believe it or not, most users--even our geeky Linux
> > brethren--have great difficulty understanding that something does not
> > work because what is in an app's configuration does not match the
> > filesystem. Quite often, to respond to a problem report, I have to make
> > just a couple of exchanges to ensure a proper configuration.
> >
> > I have been supporting Linux 1394 for almost 6 years, and this is the
> > first request I can recall for this change. So, do you think I am going
> > to make an interface change to a heavily dependent library for one
> > requester and add to mine and others' support headaches? Hell fucking n=
o!
> > And if I keep the interface by simply adding a new variant of
> > raw1394_new_handle(), do you think I am going to change Kino to require=
 a
> > new version of libraw1394 that no distro has and to offer a way for use=
rs
> > to configure thereby increasing their likelihood of breaking it? No. The
> > only reason I have to do this for dv1394 today is because of a design
> > fault of dv1394 and the lack of consistency in device file naming.
> >
> > If you are advanced enough to not use /dev/raw1394, then you are advanc=
ed
> > enough to make the status quo work on your particular system. And I see
> > you have, by using a simple symlink.
> >
> > -----------------------------------------------------------------------=
--
> > Take Surveys. Earn Cash. Influence the Future of IT
> > Join SourceForge.net's Techsay panel and you'll get the chance to share
> > your opinions on IT & business topics through brief surveys - and earn
> > cash
> > http://www.techsay.com/default.php?page=3Djoin.php&p=3Dsourceforge&CID=
=3DDEVDEV
> > _______________________________________________
> > mailing list linux1394-devel@lists.sourceforge.net
> > https://lists.sourceforge.net/lists/listinfo/linux1394-devel



