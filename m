Subject: Re: [RFC] dynamic minor allocation below ieee1394 major number
From: Johannes Berg <johannes@sipsolutions.net>
In-Reply-To: <43DB9D7B.4020004@s5r6.in-berlin.de>
References: <1138235156.10202.11.camel@localhost>
	 <43D94139.7010302@s5r6.in-berlin.de> <1138361413.5983.22.camel@localhost>
	 <43DA7498.8000703@s5r6.in-berlin.de> <1138390474.5983.63.camel@localhost>
	 <43DA82E1.1040502@s5r6.in-berlin.de>  <1138394427.20521.0.camel@localhost>
	 <1138396623.20521.9.camel@localhost> <1138397089.20521.11.camel@localhost>
	 <1138399669.20521.19.camel@localhost> <43DB5986.1090008@s5r6.in-berlin.de>
	 <1138449521.20521.38.camel@localhost> <43DB7080.6070508@s5r6.in-berlin.de>
	 <1138455335.20521.53.camel@localhost>  <43DB9D7B.4020004@s5r6.in-berlin.de>
Content-Type: multipart/signed; micalg=pgp-sha1; protocol="application/pgp-signature"; boundary="=-aRG78wpcxYie68WHvaGy"
Message-Id: <1138466749.20521.66.camel@localhost>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Jan 28 08:47:06 2006
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

--=-aRG78wpcxYie68WHvaGy
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

On Sat, 2006-01-28 at 17:36 +0100, Stefan Richter wrote:
> I suggest you go ahead like you think is best. Once you have a full set=20
> of working patches to add your driver, I or anybody else who has=20
> complaints could then try to come up with alternative code for the=20
> device mamangement part. I think only an actual implementation attempt=20
> will really reveal the upsides and downsides of alternative approaches.

Alright. I'll post new patches that work in a week or so.

> If mem1394 had to work without nodemgr, it had to
>   - watch for host additions and removals,
>   - fetch GUIDs after each bus reset (since you want to bind to GUIDs,
>     not to node IDs) and check whether nodes were added or went away
> by itself. An LDM representation won't be necessary AFAICS, just an=20
> internal list of nodes. --- No, wait, an LDM representation is necessary=
=20
> in order to get hotplug events, or isn't it? This would effectively mean=
=20
> we are back at nodemgr. (No hotplug events -> no automatic creation of=20
> proper device files, right?)

Right. That's the problem.

> The question is more about "want" than "need". However, unless you add=20
> an node_entry.ignore_driver or test nodemgr's global ignore_drivers=20
> switch in nodemgr_bus_match_ne(), ieee1394's ignore_drivers parameter=20
> won't be honored by node drivers which is certainly not what people expec=
t.

Good point.

> > +struct hpsb_node_driver {
> > +	/* The name of the driver, e.g. mem1394=20
> > +	 * ?? I don't see where this is used for the protocol driver...
> > +	 * and I certainly don't use it here at the moment. */
> > +	const char *name;
>=20
> Unless I am missing something, hpsb_protocol_driver.name is not used=20
> anywhere. Maybe it is just heritage from Linux 2.4. But removing it=20
> would constitute an API change which breaks out-of-tree drivers while=20
> providing little benefit.
>=20
> But a hpsb_node_driver.name should not be added unless there is real use=
=20
> for it.

Good. I'll remove it. I just thought I had overlooked some use.

> > +	/*
> > +	 * The update function is called when the node has just
> > +	 * survived a bus reset, i.e. it is still present on the bus.
>=20
> Well, you don't call it yet. :-)
>=20
> > +	 * However, it may be necessary to reestablish the connection
> > +	 * or login into the node again, depending on the protocol. If the
> > +	 * probe fails (returns non-zero), we unbind the driver from this
> > +	 * device.
> > +	 */
> > +	int (*update)(struct unit_directory *ud);
>=20
> 	int (*update)(struct node_entry *ne);
>=20
> Anyway, don't add this one either until you start using it in nodemgr.

ouch^2. I'll fix both of this.

> As mentioned, some further additions to nodemgr_suspend_ne(),=20
> nodemgr_resume_ne(), nodemgr_update_pdrv(), and probably struct=20
> nodemgr_ne_class and more seem necessary.

Hm, I thought the LDM would call the drivers suspend stuff. I don't
know, will check. Or for what should it need additions? I'll need to
take a look

> BTW, is it possible with this approach to bind multiple node_drivers to=20
> the same node_entry?

Good question. A quick look suggests that it is not, but I suppose it
should be. Uh oh. That might be hard to fix.

Ok. Thanks for your comments. I'll come back with new patches in a few
days, have to leave now.

johannes

--=-aRG78wpcxYie68WHvaGy
Content-Type: application/pgp-signature; name=signature.asc
Content-Description: This is a digitally signed message part

-----BEGIN PGP SIGNATURE-----
Comment: Johannes Berg (SIP Solutions)

iQIVAwUAQ9ufvKVg1VMiehFYAQKtrg//Wqg9Pqs/lnMZoqhF4lzxZIqxQ0lm1qtD
kB+faDQz1UKJJne+4FivwxiZpEl1VwKFd4qC+QfovpSN9850K7SnJZXeCMaw8yMj
XNvFKrFKvCDYrUpopUB7vM/WbKVxtoTO80MIPWlH0CUW1LQx83h3xKlZRw5vFl8Z
4kM86bG0jQFHNJqF8eYx1pX8A7hisG0JRH4xEQetgfjknZrLRQVBy2a0cG0wWCOO
l+fbl/qnS/iZWwNipv0B5xALjKWfrJDgn3vJhccyzCn0Ap21LevXiDvALTDGFaEK
4EEmAHApVKDmKPJ33OOAWIxP78OscAJHBpOSuZpE5NNssnPfD54tki4HSv28wpNZ
ImBRnuGix/Oxb4c0DP8JrImWcTJLW6bknp68Jcipvh7lBDo28zK8QFvDCPRh3umr
yysbC/y3dijRXNfgiYblqNFZeLwV+rEUMMIFJ7vM/SUERemshj1wBjqgn1vHimUZ
n4r+DiF6Q2jaDYL58HG7Aa5hA07w9BawqOYmPZ66d30P+HdLA685MmMfykDjS9vN
pStSbYKnS4w6o87H+iB8cgzpsLeLfNwEqtxwPdBkFQdkg4HDsa8ZQMFwRePL2JEt
Ml4WBYVUMmjob6wr6NPvQ+Dkagzqrz/r4/0ohFOKu0yXEBIQ7XOWzqF5+jHwJMAB
3GW2S+6CJ84=
=dnS9
-----END PGP SIGNATURE-----

--=-aRG78wpcxYie68WHvaGy--




