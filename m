From: Ryan Emge <ryan.emge@securearchitecture.com>
Subject: Firewire not working in 2.6.11.8 kernel
Message-Id: <20050508190916.43a80a3d.ryan.emge@securearchitecture.com>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun May  8 16:30:46 2005
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: bcollins@debian.org
Cc: linux1394-devel@lists.sourceforge.net, dennedy@COOLSITE.NET

-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA1



Ben Collins, Dan Kennedy;

I think I've narrowed it down to this

ieee1394: unsolicited response packet received - no tlabel match

Fedora Core 2/kernel 2.6.11.8 (latest stable)

Firewire Video capture using kino. Neither kino nor dvgrab actually have any video signal coming in.

I have dvgrab, raw1394, libiec.., libdv, libsamplerate, libavc and of course kino latest tarballs installed. 

Once i hit the capture button in keno, the terminal where I spawned kino from just fills the screen with this line once again

"ieee1394: unsolicited response packet received - no tlabel match
ieee1394: unsolicited response packet received - no tlabel match
ieee1394: unsolicited response packet received - no tlabel match
ieee1394: unsolicited response packet received - no tlabel match
ieee1394: unsolicited response packet received - no tlabel match

I see a whole list of people with 2.6.x kernels with this problem. I hope there is a fix real soon.

Can you let me know if there is?

Thanks.


- -- 

			 |	
			 |  Ryan O. Emge
       			 |
			 | 	                   
   Secure Architecture	 |  http://www.securearchitecture.com
			 | 
			 |
			 |  "Transparent Security through Architecture & Design"
			 |

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.2.4 (GNU/Linux)

iD8DBQFCfpwccVRRchMmUbkRAnj6AKDO1N+mF1Qlq6X5Ze9UhMmpuVhxCQCeO8vt
/w0A/HSpOhm6BZQgOkh3q/I=
=d6BW
-----END PGP SIGNATURE-----



