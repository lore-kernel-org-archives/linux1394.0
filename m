Message-ID: <425EB1F8.5020805@ptgrey.com>
From: Don Murray <donm@ptgrey.com>
MIME-Version: 1.0
Subject: Re: Camera Syncronization
References: <OF2FCF7EEE.B372A85F-ONC1256FE3.00223AE1-C1256FE3.00227CD0@gom.com> <425EB097.1060904@ptgrey.com>
In-Reply-To: <425EB097.1060904@ptgrey.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Apr 14 11:12:20 2005
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Don Murray <donm@ptgrey.com>
Cc: T.Evers@gom.com, Damien Douxchamps <damien@douxchamps.net>, Andrew Hogue <hogue@cs.yorku.ca>, linux 1394 development list <linux1394-devel@lists.sourceforge.net>, linux1394-devel-admin@lists.sourceforge.net


<shameless plug>

The support guys also just told me that if you use Point Grey cameras 
you can:

(a) get the 1394 cycle time embedded into the first N pixels of the image or
(b) set the camera to pulse the GPIO pins of the camera at the beginning 
of the integration time and connect these to your oscilloscope - that 
would probably be the most accurate way...

The advantage of (a) is that you could do it just with software.

</shameless plug>

Don





