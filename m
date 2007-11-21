Subject: Re: vandalism at wiki.linux1394.org
From: Ben Collins <ben.collins@ubuntu.com>
In-Reply-To: <4743FFD7.3090200@s5r6.in-berlin.de>
References: <4743FFD7.3090200@s5r6.in-berlin.de>
Date: Wed, 21 Nov 2007 09:07:52 -0500
Message-Id: <1195654072.6211.119.camel@cunning>
Mime-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Thanks, done.

On Wed, 2007-11-21 at 10:52 +0100, Stefan Richter wrote:
> Options +FollowSymLinks
> RewriteEngine On
> 
> RewriteCond %{HTTP_REFERER} ^$
> RewriteCond %{REQUEST_URI} UserPreferences
> RewriteRule .* - [F]
-- 
Ubuntu   : http://www.ubuntu.com/
Linux1394: http://wiki.linux1394.org/
SwissDisk: http://www.swissdisk.com/




