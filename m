Message-ID: <F3E26E8119E53149BFD2BA20063D1784332F5F@xrose01.rose.hp.com>
From: "SWAGERTY,PAUL (HP-Roseville,ex1)" <paul_swagerty@hp.com>
Subject: RE: GASP-666 results (Re: PATCH: gasp-666)
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Nov 15 09:21:04 2002
Content-Type: text/plain;
	charset="iso-8859-1"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394dev <linux1394-devel@lists.sourceforge.net>

Have you looked at ip1394? The last time that I looked at it...admitedly
about two years ago, all that it needed was the addition of GASP support for
the ARPs in order to be compliant. That may be easier than trying to make
eth1394 compliant.

Paul (the lurker) Swagerty

-----Original Message-----
From: Steve Kinneberg [mailto:kinnebergsteve@acmsystems.com]
Sent: Friday, November 15, 2002 9:05 AM
To: Jurgen Kramer
Cc: Linux1394dev
Subject: Re: GASP-666 results (Re: PATCH: gasp-666)


On Fri, 2002-11-15 at 04:28, Jurgen Kramer wrote:
> Hi Steve,
> 
> I have just played a bit with your latest GASP patch. When I use two
> Linux machines with eth1394 there are no problems at all. IP traffic is
> happily sent between them. When I boot one machine into XP this message
> sometimes appears:
> 

Thanks, for giving it a try.  I wasn't really expecting it to work with
WinXP because there is still a lot to do to get eth1394  compliant with
the RFC.  But its still an interesting test.


-- 
Steve Kinneberg
ACM Systems
3034 Gold Canal Drive
Rancho Cordova, CA  95670
Phone: (916) 463-7987
Email: kinnebergsteve@acmsystems.com



-------------------------------------------------------
This sf.net email is sponsored by: To learn the basics of securing 
your web site with SSL, click here to get a FREE TRIAL of a Thawte 
Server Certificate: http://www.gothawte.com/rd524.html
_______________________________________________
mailing list linux1394-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux1394-devel



