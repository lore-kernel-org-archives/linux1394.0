From: Alois Flammensboeck <alois.flamme@gmx.de>
Subject: Re: How to break a isochronous transmission clean?
References: <200311181152.22043.alois.flamme@gmx.de> <12639.1069225462@www63.gmx.net>
In-Reply-To: <12639.1069225462@www63.gmx.net>
MIME-Version: 1.0
Message-Id: <200311190834.33756.alois.flamme@gmx.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Nov 18 23:35:10 2003
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

> Did you try handling the case simply in your app ?
> I.e. when you call stop, also set a boolean variable to false, which you
> can
>
> check in your iso recv handler ?


Thanks for your answer, but now I have solved the Problem. It was that I tried 
to stop iso receiving in another thread as I have started from. Now, as the 
transmission is completely made from one thread, there aren't any Problems 
anymore.

Bye
Alois 




