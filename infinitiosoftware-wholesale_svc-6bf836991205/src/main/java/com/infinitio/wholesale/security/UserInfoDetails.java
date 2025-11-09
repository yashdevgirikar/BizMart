package com.infinitio.wholesale.security;

import com.infinitio.wholesale.model.User;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.core.GrantedAuthority;
import org.springframework.security.core.authority.SimpleGrantedAuthority;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.stereotype.Component;

import java.util.Collection;
import java.util.List;
import java.util.stream.Collectors;


@Component
public class UserInfoDetails implements UserDetails {

    private final User userEntity;
    private final boolean accountNonExpired;
    private final boolean accountNonLocked;
    private final boolean credentialsNonExpired;
    private final boolean enabled;

    private Collection<? extends GrantedAuthority> authorities;

    @Autowired
    public UserInfoDetails() {
        this.userEntity = new User();
        this.accountNonExpired = false;
        this.accountNonLocked = false;
        this.credentialsNonExpired = false;
        this.enabled = false;

    }

    public UserInfoDetails(User userEntity, Collection<? extends GrantedAuthority> authorities) {
        this.enabled = true;
        this.accountNonExpired = true;
        this.credentialsNonExpired = true;
        this.accountNonLocked = true;
        this.userEntity = userEntity;
        this.authorities = authorities;
    }

    public static UserInfoDetails build(User userEntity) {
        List<GrantedAuthority> authorities = userEntity
				.getRole().stream().map(role -> new SimpleGrantedAuthority(role.getRoleName()
				.name()))
				.collect(Collectors.toList());
        return new UserInfoDetails(userEntity, authorities);
    }

    @Override
    public Collection<? extends GrantedAuthority> getAuthorities() {
        return authorities;
    }

    @Override
    public String getPassword() {
        return userEntity.getPassword();
    }

    @Override
    public String getUsername() {
        return userEntity.getUserName();
    }

    @Override
    public boolean isAccountNonExpired() {
        return this.accountNonExpired;
    }

    @Override
    public boolean isAccountNonLocked() {
        return this.accountNonLocked;
    }

    @Override
    public boolean isCredentialsNonExpired() {
        return this.credentialsNonExpired;
    }

    @Override
    public boolean isEnabled() {
        return this.enabled;
    }

}
