Message-ID: <3E3EE184.14C35E7@zeep.eecg.toronto.edu>
From: "W. James MacLean" <maclean@zeep.eecg.toronto.edu>
MIME-Version: 1.0
Subject: Re: Sony DFW-VL500
References: <E18fQbg-0003VI-00@sc8-sf-list2.sourceforge.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Feb  3 13:48:05 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi Damien,

I have it working now. It turned out that the 1394 subsystem was a bit
sensitive about the initialization of things. If I plug in the camera,
force a bus reset (say using gscanbus), and *then* start Coriander (my
version is old, 0.22) then it seems to work fine.

Otherwise sometimes Coriander would refuse to start saying that there
were no digital cameras on the bus, or it would start but would hang or
crash after attempting to start iso transfer.

Cheers,

James

> Subject: Re: Sony DFW-VL500
> From: Damien Douxchamps <d.douxchamps@tele.ucl.ac.be>
> To: linux1394-devel@lists.sourceforge.net
> Organization: UCL
> Date: 02 Feb 2003 15:57:57 +0100
> 
> I'm using these cameras for two years without any serious troubles.
> Could you be more specific about your problem? For example, do you use
> video1394 or raw1394 for transfer? ...


-- 
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
| W. James MacLean                         Assistant Professor |
| maclean@zeep.eecg.toronto.edu   Electrical & Computer Engineering |
| Tel: (416) 946-7285                    University of Toronto |
| Fax: (416) 946-8734                   10 King's College Road |
| www.eecg.toronto.edu/~maclean/       Toronto, Canada M5S 3G4 |
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~



