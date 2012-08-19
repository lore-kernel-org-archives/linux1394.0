From: Peter Hurley <peter@hurleysoftware.com>
Date: Sun, 19 Aug 2012 15:25:57 -0400
Subject: sbp2 locking the card?
Message-ID: <1345404357.7706.80.camel@thor>
Content-Language: en-US
MIME-Version: 1.0
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "linux1394-devel@lists.sourceforge.net" <linux1394-devel@lists.sourceforge.net>

While reconnoitering issues surrounding bus address handlers, I ran
across this block of code in the sbp2 driver's status handler,
sbp2_status_write():

	.....

	/* Lookup the orb corresponding to this status write. */
	spin_lock_irqsave(&card->lock, flags);
	list_for_each_entry(orb, &lu->orb_list, link) {
		if (STATUS_GET_ORB_HIGH(status) =3D=3D 0 &&
		    STATUS_GET_ORB_LOW(status) =3D=3D orb->request_bus) {
			orb->rcode =3D RCODE_COMPLETE;
			list_del(&orb->link);
			break;
		}
	}
	spin_unlock_irqrestore(&card->lock, flags);

	.....

Does someone know why the sbp2 driver is preventing every transaction
from being sent while it scans what appears to be a private list per
LUN?

Should claiming the card lock be replaced with a per-LUN lock instead?

Regards,
Peter Hurley



