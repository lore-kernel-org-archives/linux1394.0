From: Ben Collins <bcollins@debian.org>
Subject: Re: [SVN-Commits] rev 1062 - branches/config-rom-2.4
Message-ID: <20030924170903.GJ718@phunnypharm.org>
References: <E19zm4S-0001Gh-BC@bristol.phunnypharm.org> <20030924165802.GI718@phunnypharm.org>
Mime-Version: 1.0
In-Reply-To: <20030924165802.GI718@phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Sep 24 10:35:02 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: kberg@linux1394.org

On Wed, Sep 24, 2003 at 12:58:02PM -0400, Ben Collins wrote:
> >  #define csr1212_for_each_dir_entry(_csr, _kv, _dir, _pos)			\
> > -	if ((_kv = NULL) || csr1212_get_keyval((_csr), (_dir)))			\
> > -		for (_pos = (_dir)->value.directory.dentries_head;		\
> > -		     _pos; _pos = _pos->next)					\
> > -			for (_kv = csr1212_get_keyval((_csr), _pos->kv);	\
> > -			     _kv; _kv = csr1212_get_keyval((_csr), _kv->associate))
> > +	for (csr1212_get_keyval((_csr), (_dir)),				\
> > +	     _pos = (_dir)->value.directory.dentries_head,			\
> > +	     _kv = csr1212_get_keyval((_csr), _pos->kv);			\
> > +	     (_kv) && (_pos);							\
> > +	     (_kv->associate == NULL) ?						\
> > +		     ((_pos = _pos->next) &&					\
> > +		      (_kv = csr1212_get_keyval((_csr), _pos->kv))) :		\
> > +		     (int)(_kv = csr1212_get_keyval((_csr), _kv->associate)))
> >  
> >  
> > +
> >  #endif /* __CSR1212_H__ */
> 
> How about changing this instead to be :
> 
> #define csr1212_for_each_dir_entry(_csr, _kv, _dir, _pos)	\
> do {								\
> 	.... /* All the code */					\
> } while(0)
> 
> Then you wont have these problems.

Ignore me. I misunderstood the use of this code and the problem you were
fixing.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



