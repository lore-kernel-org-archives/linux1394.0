From: Andrew de Quincey <adq_dvb@lidskialf.net>
Subject: Re: 2.6.0-test7 nforce2 ipod problem
References: <200310170024.01678.adq_dvb@lidskialf.net> <1067214438.1747.9.camel@Wizard.knechthome.com> <20031027013137.GF7904@phunnypharm.org>
In-Reply-To: <20031027013137.GF7904@phunnypharm.org>
MIME-Version: 1.0
Message-Id: <200310271002.55567.adq_dvb@lidskialf.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Oct 27 02:04:30 2003
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>, Mark Knecht <markknecht@comcast.net>
Cc: Linux-1394-X-Dev <linux1394-devel@lists.sourceforge.net>

On Monday 27 October 2003 01:31, Ben Collins wrote:
> >    However, according to Andrew's responses, he said it works correctly
> > under Win XP *and* 2.4.22. This seems to be an issue for him only under
> > 2.6. Since the silicon is common, and 2.4.22 works, it sounds like 2.6
> > support is broken somehow.
>
> Reread his last email. He says that none of the kernels work, unless he
> boots his machine in a particular way in which the iPod recognizes the
> connection, and then any kernel versions works. The only difference is
> under XP, this doesn't have to happen, which leads me to believe there
> is a work around.

Hi, dunno if this is any help. Its definitely using the current nforce2 
workaround in the code; I turned on full debugging and got the  "Detected 
bus-reset loop. Forced a bus reset!" message. So as you say, sounds like 
there is another issue.

Incidentally, theres no sign of an nforce2-specific firewire driver; any 
workaround has to be in MS's standard ieee1394 drivers.





